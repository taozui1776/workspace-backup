#!/usr/bin/env python3
"""
投资追踪工具 - 简单的持仓管理和收益计算
"""

import json
import os
from datetime import datetime
from typing import List, Dict, Optional
import csv

DATA_FILE = os.path.expanduser("~/.openclaw/workspace/data/portfolio.json")

def load_portfolio() -> Dict:
    """加载投资组合数据"""
    if os.path.exists(DATA_FILE):
        with open(DATA_FILE, 'r', encoding='utf-8') as f:
            return json.load(f)
    return {"holdings": [], "transactions": []}

def save_portfolio(data: Dict):
    """保存投资组合数据"""
    os.makedirs(os.path.dirname(DATA_FILE), exist_ok=True)
    with open(DATA_FILE, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)

def add_transaction(symbol: str, action: str, price: float, shares: float, date: str = None):
    """添加交易记录
    
    Args:
        symbol: 股票代码 (如 AAPL, 00700.HK)
        action: buy 或 sell
        price: 成交价格
        shares: 股数
        date: 交易日期 (默认今天)
    """
    if date is None:
        date = datetime.now().strftime('%Y-%m-%d')
    
    portfolio = load_portfolio()
    transaction = {
        "date": date,
        "symbol": symbol.upper(),
        "action": action.lower(),
        "price": price,
        "shares": shares,
        "amount": round(price * shares, 2)
    }
    portfolio["transactions"].append(transaction)
    
    # 更新持仓
    update_holdings(portfolio, symbol.upper(), action.lower(), price, shares)
    
    save_portfolio(portfolio)
    print(f"✓ 已记录: {action} {shares} 股 {symbol} @ {price}")

def update_holdings(portfolio: Dict, symbol: str, action: str, price: float, shares: float):
    """更新持仓信息"""
    holdings = {h["symbol"]: h for h in portfolio["holdings"]}
    
    if symbol not in holdings:
        if action == "buy":
            holdings[symbol] = {
                "symbol": symbol,
                "shares": shares,
                "avg_cost": price,
                "total_cost": price * shares
            }
    else:
        holding = holdings[symbol]
        if action == "buy":
            total_shares = holding["shares"] + shares
            total_cost = holding["total_cost"] + (price * shares)
            holding["shares"] = total_shares
            holding["avg_cost"] = round(total_cost / total_shares, 4)
            holding["total_cost"] = round(total_cost, 2)
        elif action == "sell":
            holding["shares"] -= shares
            holding["total_cost"] = round(holding["avg_cost"] * holding["shares"], 2)
            if holding["shares"] <= 0:
                del holdings[symbol]
    
    portfolio["holdings"] = list(holdings.values())

def show_holdings():
    """显示当前持仓"""
    portfolio = load_portfolio()
    
    if not portfolio["holdings"]:
        print("暂无持仓")
        return
    
    print("\n📊 当前持仓:")
    print("-" * 60)
    print(f"{'代码':<15} {'持仓':>10} {'均价':>12} {'总成本':>15}")
    print("-" * 60)
    
    total_cost = 0
    for h in portfolio["holdings"]:
        print(f"{h['symbol']:<15} {h['shares']:>10.2f} {h['avg_cost']:>12.2f} {h['total_cost']:>15.2f}")
        total_cost += h['total_cost']
    
    print("-" * 60)
    print(f"{'总成本':<15} {'':>10} {'':>12} {total_cost:>15.2f}")

def show_transactions(limit: int = 10):
    """显示最近交易记录"""
    portfolio = load_portfolio()
    transactions = portfolio["transactions"][-limit:]
    
    if not transactions:
        print("暂无交易记录")
        return
    
    print(f"\n📜 最近 {len(transactions)} 笔交易:")
    print("-" * 70)
    print(f"{'日期':<12} {'代码':<12} {'操作':<6} {'价格':>10} {'股数':>10} {'金额':>12}")
    print("-" * 70)
    
    for t in transactions:
        action_cn = "买入" if t['action'] == 'buy' else "卖出"
        print(f"{t['date']:<12} {t['symbol']:<12} {action_cn:<6} {t['price']:>10.2f} {t['shares']:>10.2f} {t['amount']:>12.2f}")

def calculate_profit(symbol: str, current_price: float):
    """计算单个持仓的盈亏"""
    portfolio = load_portfolio()
    
    holding = next((h for h in portfolio["holdings"] if h["symbol"] == symbol.upper()), None)
    if not holding:
        print(f"未持有 {symbol}")
        return
    
    market_value = current_price * holding["shares"]
    profit = market_value - holding["total_cost"]
    profit_pct = (profit / holding["total_cost"]) * 100 if holding["total_cost"] > 0 else 0
    
    print(f"\n📈 {symbol} 盈亏分析:")
    print(f"  持仓: {holding['shares']:.2f} 股")
    print(f"  成本均价: {holding['avg_cost']:.2f}")
    print(f"  当前价格: {current_price:.2f}")
    print(f"  市值: {market_value:.2f}")
    print(f"  总成本: {holding['total_cost']:.2f}")
    print(f"  盈亏: {profit:+.2f} ({profit_pct:+.2f}%)")

def export_to_csv():
    """导出交易记录到 CSV"""
    portfolio = load_portfolio()
    
    if not portfolio["transactions"]:
        print("无交易记录可导出")
        return
    
    csv_file = os.path.expanduser("~/portfolio_transactions.csv")
    with open(csv_file, 'w', newline='', encoding='utf-8') as f:
        writer = csv.DictWriter(f, fieldnames=["date", "symbol", "action", "price", "shares", "amount"])
        writer.writeheader()
        writer.writerows(portfolio["transactions"])
    
    print(f"✓ 已导出到: {csv_file}")

if __name__ == "__main__":
    import sys
    
    if len(sys.argv) < 2:
        print("""
投资追踪工具

用法:
  python portfolio.py buy <代码> <价格> <股数> [日期]   - 记录买入
  python portfolio.py sell <代码> <价格> <股数> [日期]  - 记录卖出
  python portfolio.py holdings                           - 显示持仓
  python portfolio.py transactions [数量]                - 显示交易记录
  python portfolio.py profit <代码> <当前价格>           - 计算盈亏
  python portfolio.py export                             - 导出 CSV

示例:
  python portfolio.py buy AAPL 150.0 100
  python portfolio.py buy 00700.HK 380.5 500 2024-03-15
  python portfolio.py profit AAPL 180.0
        """)
        sys.exit(0)
    
    cmd = sys.argv[1]
    
    if cmd == "buy" or cmd == "sell":
        if len(sys.argv) < 5:
            print(f"用法: python portfolio.py {cmd} <代码> <价格> <股数> [日期]")
            sys.exit(1)
        symbol, price, shares = sys.argv[2], float(sys.argv[3]), float(sys.argv[4])
        date = sys.argv[5] if len(sys.argv) > 5 else None
        add_transaction(symbol, cmd, price, shares, date)
    
    elif cmd == "holdings":
        show_holdings()
    
    elif cmd == "transactions":
        limit = int(sys.argv[2]) if len(sys.argv) > 2 else 10
        show_transactions(limit)
    
    elif cmd == "profit":
        if len(sys.argv) < 4:
            print("用法: python portfolio.py profit <代码> <当前价格>")
            sys.exit(1)
        calculate_profit(sys.argv[2], float(sys.argv[3]))
    
    elif cmd == "export":
        export_to_csv()
    
    else:
        print(f"未知命令: {cmd}")
