Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836050;
	b=37LwPjIs70Jaa3DbAb8Lz6tQFBDOnd1t/1z+w9mL6tjYS2fdV5+AE7CPEsELMl5Ni8tW
	 Vjt75M8h7c46x9+ackiMPuwjAb7DTVOraMVPvT3LY/JQonRnvzrYUk4P3HaLgq5f69BOO
	 Py1M7H7DsxoJBehQj6Od9NQW2Tr5xCJGsrDUBVWTBIc+b07EzOO30q+xgmRnNnjXYEZ/r
	 JmMxsN7r5hcxrOwKpj0/ueXBZ3rSlKyPLUUTyUiNZ124c7PrhJFCRS/9lFmaDQpHme/6b
	 hI+hh6jy7cl+mpxMxErKzmgqu7lnzv/HR+/5snPUZ4su5H8H+78+vwoJCHDwxYZ+5Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yWIMWhAFV3Oe8gWuZF8QA4Pbx3F19MbN4kY1WA0zgsQ=;
	b=gD4TXF/sZosQAZ81KtV7VYyUA3Chsf/ggmF0rRpBi4MgbtNjBeCiK0RUteP+zoh+JAvt
	 cEXjxNfvuaqDfTz9eF2PjxWqG4IMQvLHfzIqy/SgeOAKPKoO00qyIiL/gd3ahIt2QsPyY
	 Ju3OH8vZDaNgaL2wxoYrnXcbo/bqrLi1TDCwJpu+Qyh2oenmK3pnLmPB4Y2OM9WiDw2Ov
	 tvHnJ+48aJk8mcYs0cRIdFpKVpT8QGl7r4BB69bjFfhMmg7P+tYl0B9bHFqnpQY61emFX
	 4kaaiVCQ2bJuiYM6hac1CTGgYnhHEzWJkbHmlF6d38GFfZ1J+k8amGudNEabf+Bh79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7qhKcsR;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A54606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 06:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7qhKcsR
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f24950ad78so628837b3a.0
        for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 22:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797836049; x=1798440849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWIMWhAFV3Oe8gWuZF8QA4Pbx3F19MbN4kY1WA0zgsQ=;
        b=c7qhKcsRmbbjer67TYKglCDC4wvl03xba4WSd3eAOjNrqfyj49JYjQObEgylSLlsRO
         MUp8aVWcHwfV70YfXNTI5cPyC/XMgEr0i/BG2LpwdSw5FrCFgIh6Gg1EcCnB2YOLB9+W
         GJ5quXHNRD6wpcBifSS3dVrczzH4arGuerf1nFrGdsUOAeehkpIoE4FB8ka0elF8mre7
         bTXG5KxGIG7qtGcUXUd2lnVZkFC5MnGofYTl190U0Be088JRzjOLOPOFHyXlG0t0c4Jh
         cWMAM9JMpu5ozoIr1I4XzmKWun6KIB6gZYOc/UtQ8N4lWVKFqb/GwwKzmsDclEpYPjqH
         Lqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836049; x=1798440849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWIMWhAFV3Oe8gWuZF8QA4Pbx3F19MbN4kY1WA0zgsQ=;
        b=Pa7dM0GxNhS0/XPLkFg28PkPf4eDH6COKYSqXftdWZvteiQgNv+onoAnkYiu9uAba5
         /ACX2bYk/urwo+332RyOEdCmVFu7FO4mq7DuLLg5AcMSh9j4cDK9RrXzqukSg/7KK68u
         5B3yBDh65HKq7wnV+092AMVZS0be0QdBzaDj/VUiZGGUlbav4UaVRV4mHpWGX2YeJoQQ
         tffl5XVXKlh28wzP+TjlsW1eUKFo9VdEHMBmy86RBYGRuKhBWS1y2ykN9TCLoUu9CvUv
         uLfJWb8VRVqjpaESjiPQnxUxWn+zn3/GbOiw/lEL05Pg3s5XlBfQm6O9CKANr5x98eaj
         ZLHg==
X-Gm-Message-State: AB4q+uFSi0OP9j2bvnkTKio/Yc21m5+qffCdveqAm6r/4UvH3EyJztyk
	UeImohb3XcYYJrXtzzxHQFr+Dyu10nEubx2UZldZTjfV2RxXjybN/7+9nUF6gA==
X-Gm-Gg: AZFdTZeBMjWUhMvCQaDdtM1SyZPhKR9b9NDjSDsJ5APpndodIjxC0TqgjRDu7hb7GwG
	jmMQEtfpXdTFounodfsUk/OhviCq5KAP1gwIBUfAWp+iGjX3VrVnDLDm86dDwATU5UPJddxBoMD
	Q04SVoKkVzpfo+E823zR2gq/KGsGgm9KNRaiJQJvW9D/z1tjnX+j+YinKlhWW+mBOD5WTRDjAxL
	KxqeHm8eW4IAQhkno9YRHFG8RfTClEtDy6F2K3PsIuionbMI5Y1DAdJB7OntisirMuaAGw/mrPj
	ehkvhdbyq1+v4RaLuToy9Kj2OL1IrttIBgj41Pm/Lj+6YNiY/27PsptudRv7NNJdrAier84DgiX
	JkzPK6rtsZOeJs9LX+PUMeyXO+42JExOxNUmQoU2G0byIYB+iOODEH7lM9tpem8JHwI31fDIeCx
	ZVGfYKqPNmkRsG0fRIbQFk9Yg83jU7tzbNOk1oWdhTXt+P+BomCYxqbGcnUaGqNbC5/eovGF5WR
	4qthNrUVLjXQ9Sq07RGhcvTo9zEMf+blSg1cVctOYpiqttT7NRF5qSMLh7cyXUhvutXuEougsk3
	CVEgy+NDCr0rC/TGVzCHsD0ynJVrxUjByS//0Ai/Je7dRVihTq6vr45DuPGYOTY5MU3chTzANMC
	/0Ax8+NTq6O0ry/CtT+LzyW5bCoPVsBsh723X
X-Received: by 2002:a17:90b:1350:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b9b3ad7da9mr4763982a91.29.1797836049026;
        Sun, 20 Dec 2026 22:54:09 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm10794908a91.4.2026.12.20.22.54.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 22:54:08 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH] perf stat: Count CPU time for names containing a closing parenthesis
Date: Mon, 21 Dec 2026 14:54:02 +0800
Message-ID: <20261221065402.13743-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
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
 tools/perf/tests/shell/stat.sh | 26 ++++++++++++++++++++++++++
 tools/perf/util/tool_pmu.c     |  8 +++++++-
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat.sh
index 7cd9999fd526bbd659c4578d80dd4b13b30ee5a1..d7f5fcb0faffb89eca7e0724d2d29960af9f57ac 100755
--- a/tools/perf/tests/shell/stat.sh
+++ b/tools/perf/tests/shell/stat.sh
@@ -542,6 +542,31 @@ test_stat_delay() {
   echo "stat -D test [Success]"
 }
 
+test_stat_pid_comm() {
+  echo "stat -p tool PMU test with parentheses in comm"
+  if ! env LC_ALL=C timeout 5s sh -c '
+    printf "%s\n" "perf (test)" > /proc/self/comm || exit 1
+    perf stat -x, --timeout 500 -e user_time,system_time -p "$$" &
+    stat_pid=$!
+    while kill -0 "$stat_pid" 2>/dev/null; do :; done
+    wait "$stat_pid"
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
@@ -619,6 +644,7 @@ test_stat_detailed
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
 
