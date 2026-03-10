# ⬡ Republic AI — Validator Monitor

A lightweight bash monitoring script for Republic AI testnet validators. Displays node status, validator info, wallet balance, and pending rewards in a clean terminal dashboard.

> Built by [@Sertug17](https://github.com/Sertug17) — Republic AI Testnet Validator `dolmaci-republic`

---

## 📸 Preview

```
  ⬡  Validator Monitor — dolmaci-republic
  ════════════════════════════════════════════════
  🕐 2026-03-10 23:06:25

  [ NODE STATUS ]
  ────────────────────────────────────────────────
  Moniker      : dolmaci-republic
  Network      : raitestnet_77701-1
  Son Block    : 636552
  Sync Durumu  : ✓ Senkronize
  Voting Power : 4000 RAI

  [ VALIDATOR DURUMU ]
  ────────────────────────────────────────────────
  Durum        : ✓ BONDED (Aktif)
  Stake        : 4000.99 RAI
  Komisyon     : %10.0

  [ CÜZDAN BAKİYESİ ]
  ────────────────────────────────────────────────
  Ana Cüzdan   : 7006.37 RAI
```

---

## 🚀 Quick Start

```bash
# 1. Download the script
wget https://raw.githubusercontent.com/Sertug17/republic-validator-tools/main/republic_monitor.sh

# 2. Make it executable
chmod +x republic_monitor.sh

# 3. Edit your validator address inside the script
nano republic_monitor.sh

# 4. Run it
./republic_monitor.sh
```

---

## ⚙️ Configuration

Open `republic_monitor.sh` and update these variables at the top:

```bash
HOME_DIR="/root/.republic"          # Your node home directory
VALIDATOR="raivaloper1..."          # Your validator operator address
WALLET="rai1..."                    # Your main wallet address
CHAIN_ID="raitestnet_77701-1"       # Republic testnet chain ID
```

---

## 📊 What It Shows

| Section | Info |
|---|---|
| Node Status | Moniker, network, latest block, sync status, voting power |
| Validator | Bond status, total staked RAI, commission rate |
| Wallet | Available RAI balance |
| Rewards | Pending staking rewards |

---

## 🔁 Auto-Run (Optional)

Run every 10 minutes with cron:

```bash
crontab -e
# Add this line:
*/10 * * * * /root/republic_monitor.sh >> /var/log/republic_monitor.log 2>&1
```

Or watch live every 30 seconds:

```bash
watch -n 30 ./republic_monitor.sh
```

---

## 📋 Requirements

- Ubuntu 20.04 / 22.04 / 24.04
- `republicd` installed and running
- `python3` (pre-installed on most systems)

---

## 🌐 Network Info

| Parameter | Value |
|---|---|
| Chain ID | `raitestnet_77701-1` |
| Token | `RAI` (smallest unit: `arai`) |
| Explorer | [points.republicai.io](https://points.republicai.io) |
| GitHub | [github.com/RepublicAI](https://github.com/RepublicAI) |

---

## 📄 License

MIT License — free to use, modify, and share.

---

*Built with ❤️ for the Republic AI community*

---

## Türkçe

### Kurulum

```bash
# Script'i indir
wget https://raw.githubusercontent.com/Sertug17/republic-validator-tools/main/republic_monitor.sh

# Çalıştırma izni ver
chmod +x republic_monitor.sh

# Script içindeki değişkenleri kendi adreslerinle güncelle
nano republic_monitor.sh

# Çalıştır
./republic_monitor.sh
```

### Neler Gösterir?
- ✅ Node sync durumu ve son block
- ✅ Validator bond durumu ve stake miktarı
- ✅ Cüzdan RAI bakiyesi
- ✅ Birikmiş ödüller
