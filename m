Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843438;
	b=gRny+Dn40l7JZX885b+nIlSXAK/3bU4unRqxO2ClOGRL6czEYOp2MY8jgT5n8dtREWBv
	 +c2bI5wKF1cIEBNQdhEjmv9D4PEt+Ix5A4AM0namPAG5d6eEH8fTnewCKGJeUWtXAwMSA
	 nFqGdiLtzML2oi5okAgEDdX/LHnS0BAR1KdGzlO92VtgJJxr3xJVhMLlSUu9+i169vFzx
	 zsBwEVCDH1Oja7Kq7/DsaQw92lGNHDuZ5z2CntLix3JSfaFp6T38DWPM7batJmimvukHR
	 y+My87uLBKkc/e286NbPCsfm6PJhRnReUvx59H3IeF2BxGU9DmsBf/aORkpqdhqKIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jKhk3rgMjyQ0EAXcZGJFYd/rk9ATIws/lmlEZ9kzIFY=;
	b=fJ2gI7Qn93s8wfl7BIp/08X96wWVK90qzhPj7IVpj51IXjlTw1ol3PLIGEvQE0XvR4ek
	 jORKpA8u2O02edG2OJWiIhxATTq2AoOBnID3g8vQizAuCMmMuyQW7dE6SUnc1AR0eyjXB
	 q7j5Px+tN5uit69x5g9n2PpnMduEEmrMtQzQsMN1RVPPylY2ONQkLu1Xa7x3D2sqvFB11
	 ia673McBNWhBYAebnoucCeFDwwwrCTSJ3zsOLGiXW/HLSbg0RMP3QYVS1khPUFU32s1N8
	 pTwymNMCb1iGL+5MsblNaivQaZBPPgj8oo43HhlVAZLH4kScTlJMzCjzQcn5boCirIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5ABpqbz;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB9E606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 08:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5ABpqbz
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1543312a12.1
        for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 00:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843437; x=1798448237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jKhk3rgMjyQ0EAXcZGJFYd/rk9ATIws/lmlEZ9kzIFY=;
        b=M5ABpqbzBFtnaZTzl1o2LnJeA3rYjNH33RcoUX6uHPYAfNpRizrNydwQCoH+cKK8tS
         qrHORq2tNutV/mStE1Nkwj/kPgQr3AJj4pFyE0zxwSbZVhC9oIKYUdx3+IawS8ObHcZs
         XUYgMTvJezXosl66Fvd+h/okJds7yRH2D4XsMudF78JqUNdA3eBxo3+EjquV7doUrPRh
         s9tlU0cxpxO/y+Sw+hS2CuAhH11qCTMKuOnzwEhW9axkhawJrry3j9tkU0VC8GlDlycX
         veNtWG7SS0Y38cww0duMWaiYWj5C1RnExs/qr9WCfHSAg9bn2z+jRZdSUkkK+wZfvGXd
         XiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843437; x=1798448237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jKhk3rgMjyQ0EAXcZGJFYd/rk9ATIws/lmlEZ9kzIFY=;
        b=a9b77XvJMT9UxggIWgvrluAflTMJd2ThJ1SMAe2lD3SssRTdlHHi3ETVoV4cNuZq7G
         1uIelpM6E1PxEPpuj7TqkFTFTYO+WUf22BlvyTeiVKg2s4UwVZALAHimVPPW9fxEFBOf
         tDi8/fVFIBlFEe+8ptSTeKeN0G0/iWDtweaZApiR0v7K3bKi8dY5Brrbr3RJse2rQUYV
         etC3H9KNz5/9oRiUW4Z5KTHQnowxk+Xyjnat/7c3+FMYQxLml5qXMT0OBrOAi1ilUXRP
         rcxLJyzB+8KTRXI7nUxsTk0jUhGMiAYYkrDwdWbJlv2vV/T04kCwqYI25wxmSCWkbk21
         RMqg==
X-Gm-Message-State: AB4q+uGyilWHxz9vrBxBNc4QMFCbvADhahHGwiHrC4vbzYUvg17R6PG+
	2LK+ZshnezIPopxWWYF38d6MouJ8sRwv/ZCORzsShu5yyv0yYg6OE4ZTwzWQIA==
X-Gm-Gg: AZFdTZcodg/PVwkfYKBFslHKYV2MoksveHWPPjXyxTKhYe8rFJwlqovc0DUgsNbIM/p
	4Rgd5MkbnHUWk+OWXQ+zyQlhgxv4ZzWpVLRaoij6aJcWJ2Cg5Suj66yjZL7e8EgMrfQyOa87jrT
	LhrlHGkFeL+8tqqG4qbDiiVDO0FlNTaKQ6T65C00au6X1dSbimJcLgsypQSdgo3CRs+xKtM5CXL
	rcdGS35Fh8qEIaVdL9mTvpDKUj5s4H3184NS84VcinUcAqoS9aQiJW+JWyNGTrdou50XUfEN7w2
	mRmE8Gwn8il7Ww0XkD06FsPPszYCR5Qupjvgnhx8ckrpsI2fSu5xXc5KPaFdbDMI0jggSbNZ5g8
	/H+MT+5HTA0gyRWdhDawfKejtneggjmc8yoVRipIVofl80+3P6r9MxHb50beCVqKIUT2Wo1KPkZ
	9+HUCvlImD1xZETfFulrAXzStNo84CJZ6eNvxQYa6bV4Qw6ulpTJrFF2qZofgPREBvJnbWXoDUD
	SM0cOR1hr6/ITZ7cYlHZSv+fJByjkUeaixzC6dLzJLHpWSSIlSi+sefIdlvKsSv5MqiPLge1k9b
	qdoicm1BxrD/Um0pyL7bPUeghInjls7MGcmq/EBiB2BXlYM7iHzY5qbD5wmvCBnb0JHpPUp4lal
	lVzhc0ie+54dxKjSM2S4Amx65xF9a3QMwqqJE
X-Received: by 2002:a05:6a21:1014:b0:42d:9516:2767 with SMTP id adf61e73a8af0-42d95162af5mr3416066637.39.1797843437438;
        Mon, 21 Dec 2026 00:57:17 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm5340055a12.21.2026.12.21.00.57.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 00:57:17 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH v3] perf stat: Count CPU time for names containing a closing parenthesis
Date: Mon, 21 Dec 2026 16:57:11 +0800
Message-ID: <20261221085711.51893-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221080413.92419-1-luckilystar08@gmail.com>
References: <20261221080413.92419-1-luckilystar08@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ng Tian Xun <tianxun.ng@bytedance.com>

When monitoring a PID, the user_time and system_time tool events get
their values from /proc/PID/stat. The comm field can contain a closing
parenthesis. Skipping only to the first ')' can leave the reader inside
comm, so the CPU time reads fail and perf reports zero for a busy task.

Skip to the last ')' in the existing read buffer. The stat record starts
with the PID and a name of at most 64 bytes, so its delimiter is in the
first 256-byte read. This does not change the parsing of /proc/stat or
the numeric fields.

Exercise both events on a busy process named "perf (test)" and verify
that perf reports both counters and nonzero total CPU time.

Fixes: 6828d6929b76 ("perf evsel: Refactor tool events")
Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
---
Changes since v2:
- Install worker cleanup before launch and use the last background PID.
- Run that cleanup after SIGINT and SIGTERM as well as on normal exit.
- Leave the perf parser unchanged.
 tools/perf/tests/shell/stat.sh | 40 ++++++++++++++++++++++++++++++++++
 tools/perf/util/tool_pmu.c     |  8 ++++++-
 2 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat.sh
index 7cd9999fd526bbd659c4578d80dd4b13b30ee5a1..12c730b4c1b70b69c8856d1de3410d98fce288f1 100755
--- a/tools/perf/tests/shell/stat.sh
+++ b/tools/perf/tests/shell/stat.sh
@@ -542,6 +542,45 @@ test_stat_delay() {
   echo "stat -D test [Success]"
 }
 
+test_stat_pid_comm() {
+  echo "stat -p tool PMU test with parentheses in comm"
+  if ! env LC_ALL=C timeout 5s sh -c '
+    worker_comm="perf (test)"
+    cleanup_worker() {
+      [ -n "$!" ] || return 0
+      kill "$!" 2>/dev/null || :
+      wait "$!" 2>/dev/null || :
+    }
+    trap cleanup_worker EXIT
+    trap "exit 130" INT
+    trap "exit 143" TERM
+    (
+      printf "%s\n" "$worker_comm" > /proc/self/comm || exit 1
+      while :; do :; done
+    ) &
+    worker_pid=$!
+    until grep -Fxq "$worker_comm" "/proc/$worker_pid/comm" 2>/dev/null; do
+      [ -r "/proc/$worker_pid/comm" ] || exit 1
+      sleep 0.01
+    done
+    perf stat -x, --timeout 500 -e user_time,system_time -p "$worker_pid"
+  ' > "${stat_output}" 2>&1 ||
+    ! awk -F, '
+      $3 ~ /^(user_time|system_time)$/ && $1 ~ /^[0-9]+$/ {
+        count[$3]++
+        total += $1
+      }
+      END { exit !(count["user_time"] == 1 && count["system_time"] == 1 && total > 0) }
+    ' "${stat_output}"
+  then
+    echo "stat -p tool PMU test [Failed - no CPU time counted]"
+    cat "${stat_output}"
+    err=1
+    return
+  fi
+  echo "stat -p tool PMU test [Success]"
+}
+
 test_csv_json_fail() {
   echo "stat -x <sep> -j test"
   if perf stat -x , -j true > /dev/null 2>&1
@@ -619,6 +658,7 @@ test_stat_detailed
 test_stat_repeat
 test_stat_pid
 test_stat_delay
+test_stat_pid_comm
 test_csv_json_fail
 test_hide_zero_events_stat
 
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index 9022d6fe99932469f10b83e7367e017b3aa35c9f..b752c7d3cf016bdd2901e2f19570817139b70cba 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -16,6 +16,7 @@
 #include <perf/threadmap.h>
 #include <elf.h>
 #include <fcntl.h>
+#include <string.h>
 #include <strings.h>
 
 #define INVALID_START_TIME ~0ULL
@@ -161,6 +162,7 @@ static int read_pid_stat_field(int fd, int field, __u64 *val)
 {
 	char buf[256];
 	struct io io;
+	char *comm_end;
 	int c, i;
 
 	io__init(&io, fd, buf, sizeof(buf));
@@ -170,8 +172,12 @@ static int read_pid_stat_field(int fd, int field, __u64 *val)
 		return 0;
 
 	/* Skip comm. */
-	if (io__get_char(&io) != '(' || !read_until_char(&io, ')'))
+	if (io__get_char(&io) != '(')
 		return -EINVAL;
+	comm_end = memrchr(io.data, ')', io.end - io.data);
+	if (!comm_end)
+		return -EINVAL;
+	io.data = comm_end + 1;
 	if (field == 2)
 		return -EINVAL; /* String can't be returned. */
 
