#!/bin/bash

# Директория для результатов
OUT_DIR="server_tests_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$OUT_DIR"

echo "Результаты будут сохранены в: $OUT_DIR"
echo "Запуск тестов..."

########################################
# Проверка IP на блокировки (en)
########################################
bash <(curl -Ls IP.Check.Place) -l en \
  > "$OUT_DIR/ip_check_en.txt" 2>&1

########################################
# Bench gig.ovh (RU)
########################################
wget -qO- bench.gig.ovh | bash \
  > "$OUT_DIR/bench_gig_ovh.txt" 2>&1

########################################
# Bench tlab (RU)
########################################
wget -qO- bench.tlab.pw | bash \
  > "$OUT_DIR/bench_tlab_ru.txt" 2>&1

########################################
# Bench.sh (зарубежные)
########################################
wget -qO- bench.sh | bash \
  > "$OUT_DIR/bench_sh_global.txt" 2>&1

########################################
# Speed tlab (зарубежные)
########################################
wget -qO- speed.tlab.pw | bash \
  > "$OUT_DIR/speed_tlab_global.txt" 2>&1

########################################
# Instagram audio check
########################################
bash <(curl -L -s https://bench.openode.xyz/checker_inst.sh) \
  > "$OUT_DIR/instagram_audio_check.txt" 2>&1

########################################
# YABS (IPv4)
########################################
curl -sL yabs.sh | bash -s -- -4 \
  > "$OUT_DIR/yabs_ipv4.txt" 2>&1

########################################
# IP Region (ipregion.xyz)
########################################
bash <(wget -qO- https://ipregion.xyz) \
  > "$OUT_DIR/ip_region.txt" 2>&1

########################################
# CensorCheck DPI
########################################
bash <(wget -qO- https://github.com/vernette/censorcheck/raw/master/censorcheck.sh) --mode dpi \
  > "$OUT_DIR/censorcheck_dpi.txt" 2>&1

########################################
# Sysbench CPU
########################################
sysbench cpu run --threads=1 \
  > "$OUT_DIR/sysbench_cpu.txt" 2>&1

echo "Все тесты завершены."
