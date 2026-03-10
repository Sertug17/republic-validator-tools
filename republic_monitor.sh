#!/bin/bash

# ============================================
#   Republic AI - Validator Monitor Script
#   Moniker: dolmaci-republic
#   Author: Sertug17
# ============================================

# CONFIG
HOME_DIR="/root/.republic"
CHAIN_ID="raitestnet_77701-1"
VALIDATOR="raivaloper10jadkr8aj53zwjuftv0meummqpcqmuaxul4d3w"
WALLET="rai10jadkr8aj53zwjuftv0meummqpcqmuaxm24s6c"
DENOM="arai"
RAI_DECIMALS=1000000000000000000  # 10^18

# COLORS
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color
BOLD='\033[1m'

clear

echo -e "${PURPLE}${BOLD}"
echo "  ██████╗ ███████╗██████╗ ██╗   ██╗██████╗ ██╗     ██╗ ██████╗"
echo "  ██╔══██╗██╔════╝██╔══██╗██║   ██║██╔══██╗██║     ██║██╔════╝"
echo "  ██████╔╝█████╗  ██████╔╝██║   ██║██████╔╝██║     ██║██║"
echo "  ██╔══██╗██╔══╝  ██╔═══╝ ██║   ██║██╔══██╗██║     ██║██║"
echo "  ██║  ██║███████╗██║     ╚██████╔╝██████╔╝███████╗██║╚██████╗"
echo "  ╚═╝  ╚═╝╚══════╝╚═╝      ╚═════╝ ╚═════╝ ╚══════╝╚═╝ ╚═════╝"
echo -e "${NC}"
echo -e "${CYAN}  ⬡  Validator Monitor — dolmaci-republic${NC}"
echo -e "${WHITE}  ════════════════════════════════════════════════${NC}"
echo ""

# TIMESTAMP
echo -e "${YELLOW}  🕐 $(date '+%Y-%m-%d %H:%M:%S')${NC}"
echo ""

# ── NODE STATUS ──────────────────────────────────────────
echo -e "${WHITE}${BOLD}  [ NODE STATUS ]${NC}"
echo -e "${WHITE}  ────────────────────────────────────────────────${NC}"

STATUS=$(republicd status --home $HOME_DIR 2>/dev/null)

if [ $? -ne 0 ]; then
    echo -e "${RED}  ✗ Node çalışmıyor!${NC}"
else
    LATEST_BLOCK=$(echo $STATUS | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['sync_info']['latest_block_height'])" 2>/dev/null)
    CATCHING_UP=$(echo $STATUS | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['sync_info']['catching_up'])" 2>/dev/null)
    BLOCK_TIME=$(echo $STATUS | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['sync_info']['latest_block_time'][:19])" 2>/dev/null)
    VOTING_POWER=$(echo $STATUS | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['validator_info']['voting_power'])" 2>/dev/null)
    MONIKER=$(echo $STATUS | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['node_info']['moniker'])" 2>/dev/null)
    NETWORK=$(echo $STATUS | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['node_info']['network'])" 2>/dev/null)

    if [ "$CATCHING_UP" = "False" ]; then
        SYNC_STATUS="${GREEN}✓ Senkronize${NC}"
    else
        SYNC_STATUS="${RED}⟳ Senkronize değil...${NC}"
    fi

    echo -e "  ${CYAN}Moniker      :${NC} ${WHITE}$MONIKER${NC}"
    echo -e "  ${CYAN}Network      :${NC} ${WHITE}$NETWORK${NC}"
    echo -e "  ${CYAN}Son Block    :${NC} ${WHITE}$LATEST_BLOCK${NC}"
    echo -e "  ${CYAN}Block Zamanı :${NC} ${WHITE}$BLOCK_TIME${NC}"
    echo -e "  ${CYAN}Sync Durumu  :${NC} $SYNC_STATUS"
    echo -e "  ${CYAN}Voting Power :${NC} ${GREEN}${BOLD}$VOTING_POWER RAI${NC}"
fi

echo ""

# ── VALIDATOR STATUS ──────────────────────────────────────
echo -e "${WHITE}${BOLD}  [ VALIDATOR DURUMU ]${NC}"
echo -e "${WHITE}  ────────────────────────────────────────────────${NC}"

VAL_INFO=$(republicd query staking validator $VALIDATOR --home $HOME_DIR -o json 2>/dev/null)

if [ $? -ne 0 ]; then
    echo -e "${RED}  ✗ Validator bilgisi alınamadı!${NC}"
else
    VAL_STATUS=$(echo $VAL_INFO | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['validator']['status'])" 2>/dev/null)
    TOKENS=$(echo $VAL_INFO | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['validator']['tokens'])" 2>/dev/null)
    COMMISSION=$(echo $VAL_INFO | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['validator']['commission']['commission_rates']['rate'])" 2>/dev/null)
    SHARES=$(echo $VAL_INFO | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['validator']['delegator_shares'][:20])" 2>/dev/null)

    # Convert tokens to RAI
    TOKENS_RAI=$(python3 -c "print(round(int('$TOKENS') / $RAI_DECIMALS, 4))" 2>/dev/null)
    COMMISSION_PCT=$(python3 -c "print(round(float('$COMMISSION') * 100, 1))" 2>/dev/null)

    if [ "$VAL_STATUS" = "BOND_STATUS_BONDED" ]; then
        STATUS_DISPLAY="${GREEN}✓ BONDED (Aktif)${NC}"
    elif [ "$VAL_STATUS" = "BOND_STATUS_UNBONDING" ]; then
        STATUS_DISPLAY="${YELLOW}⟳ UNBONDING${NC}"
    else
        STATUS_DISPLAY="${RED}✗ UNBONDED${NC}"
    fi

    echo -e "  ${CYAN}Durum        :${NC} $STATUS_DISPLAY"
    echo -e "  ${CYAN}Stake        :${NC} ${GREEN}${BOLD}$TOKENS_RAI RAI${NC}"
    echo -e "  ${CYAN}Komisyon     :${NC} ${WHITE}%$COMMISSION_PCT${NC}"
fi

echo ""

# ── WALLET BALANCE ────────────────────────────────────────
echo -e "${WHITE}${BOLD}  [ CÜZDAN BAKİYESİ ]${NC}"
echo -e "${WHITE}  ────────────────────────────────────────────────${NC}"

BALANCE_INFO=$(republicd query bank balances $WALLET --home $HOME_DIR -o json 2>/dev/null)

if [ $? -ne 0 ]; then
    echo -e "${RED}  ✗ Bakiye alınamadı!${NC}"
else
    BALANCE=$(echo $BALANCE_INFO | python3 -c "
import sys, json
d = json.load(sys.stdin)
balances = d.get('balances', [])
for b in balances:
    if b['denom'] == 'arai':
        print(b['amount'])
        break
else:
    print('0')
" 2>/dev/null)

    BALANCE_RAI=$(python3 -c "print(round(int('$BALANCE') / $RAI_DECIMALS, 4))" 2>/dev/null)
    echo -e "  ${CYAN}Ana Cüzdan   :${NC} ${GREEN}${BOLD}$BALANCE_RAI RAI${NC}"
    echo -e "  ${CYAN}Adres        :${NC} ${WHITE}${WALLET:0:20}...${NC}"
fi

echo ""

# ── PENDING REWARDS ───────────────────────────────────────
echo -e "${WHITE}${BOLD}  [ BEKLEYEN ÖDÜLLER ]${NC}"
echo -e "${WHITE}  ────────────────────────────────────────────────${NC}"

REWARDS_INFO=$(republicd query distribution rewards $WALLET $VALIDATOR --home $HOME_DIR -o json 2>/dev/null)

if [ $? -ne 0 ]; then
    echo -e "${YELLOW}  ~ Ödül bilgisi alınamadı${NC}"
else
    REWARD=$(echo $REWARDS_INFO | python3 -c "
import sys, json
d = json.load(sys.stdin)
rewards = d.get('rewards', [])
for r in rewards:
    if r['denom'] == 'arai':
        print(r['amount'][:20])
        break
else:
    print('0')
" 2>/dev/null)

    REWARD_RAI=$(python3 -c "print(round(float('$REWARD') / $RAI_DECIMALS, 6))" 2>/dev/null)
    echo -e "  ${CYAN}Birikmiş     :${NC} ${YELLOW}${BOLD}$REWARD_RAI RAI${NC}"
fi

echo ""
echo -e "${WHITE}  ════════════════════════════════════════════════${NC}"
echo -e "${PURPLE}  ⬡  Republic AI Testnet — github.com/Sertug17${NC}"
echo ""
