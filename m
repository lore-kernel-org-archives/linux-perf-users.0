Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840262;
	b=qHkN3k+367ZuTI3BLDKrx8oYEcGQDaRKoEkBNGSABJr7r6uWvaiYKEAh14AyP4Brxj1P
	 1PryRy4/+rlKScAh0/19grjYPJxXmlUcXBsIEZZYJVl+4AbccKVEqycl+aCuIPCUrDqqT
	 +QFm5Hq8YJoHIh79W0ZtXmkgLDaTJc+cVyRC3S5lYPR0M5tw1x8ZXqyfwPGcs/Nyw6xSK
	 L/mNwQgySKYai95sJ0RFOWwLZdllH3UUyF6hts4nV3Ni+0hkyr5K0gUaIjm5tQBZKooDX
	 818mdJsYJWkfYWBhOzd5rKcRaF9IRQfgVoTFZQUeBIAK07q9VDo6Pls/Q+KA3treaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qoTDK5sTCTNtUFqEdit0in+7BHUgUXLdYEJhi/4Enu4=;
	b=g41VUGkMwZLLNtNFp2Cvw0thgdvgwsW/G8TVufsLDlZMifp6ZpYKhmR2dvbwI4EpSdwR
	 ez6hmSYkUQtUpORKnAqAT/PRXGJe+jLjjnPin8gn9JjqG8sWB7rKB07mpcW3C1E8clkUR
	 aJMB6GDK+ZUHoWkERr9vkBHeQG410I7DD7ZpeVbeKNe24U6rDwHy5FJHNojbywVz6Vg7o
	 W6Cigj5DHIWNp43ftCLbF6P40TIMPTft0qDtVpJeQouX2dSLai/OwcSQZqjM2KoGhT5pP
	 a12NRmWweJWzvtSx9ZygDrBicmh11TvYnDmYV2iLfjyiEnciZote094ZkKJH8Rp5H5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2Kgkplk;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B71B606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 08:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B71B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2Kgkplk
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so2838040a12.1
        for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 00:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840261; x=1798445061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoTDK5sTCTNtUFqEdit0in+7BHUgUXLdYEJhi/4Enu4=;
        b=M2KgkplkBv9FcY6fj7scwzo7USS0BlGRCM6AXHrGxFplmVb9PArdi0cIs81gs2xfS5
         KRSdLvlRNdJKAVCHySH6DWNOBZ5UggKJyat7CA7JpHUG4R9/hyg8o3ght3sWwExbcBl/
         C5tkmhosdlq7Qnu0OvkGkqUAGxauKr4/MT1nhbgR/xtPvHw5hbzIneSSzg/JXiO+Lz8w
         8DB5MmGQNMKefERhGWGqk6xDmJmH7L4skxVfWtueTJ4/HWGZsRdq8hI/tI2D/QprKuWS
         GOUJNu8l7hNfTdDdgRkTrT4ujD9DAhrft2iGJageOdefN3Bvt1J4yYhz8GpDOT4bV0oS
         nmeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840261; x=1798445061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qoTDK5sTCTNtUFqEdit0in+7BHUgUXLdYEJhi/4Enu4=;
        b=KpCRyMMKHK1NZypYujGjz5tJXH2m2nxQKRRQkej/oOtHSIhQUZeofmUuYyeYd5G1vD
         zk8zN3aJFQZ7qSa3UGvttMhMq1nmWefXomyw7VRPs1Gxb7jv4Ybm8PU6uDPzue/dQVXr
         KzOyRImtsAsl4KKE5mABlhsfgaAj/udzj2It2n6C3C+yKoUogT09XqndRXy8uad60kfF
         e21kqZc3x5H1ICP6yjFQjTiiWz0WatxN2TKUVS+pxU6TiSyDdKTZ6a4VdUgAdmhTgrYF
         4oI6igkPyZs8WMmfkFrc37SYJiVeLJd3tBm3di1FRKxsnZfJvS5MxqPy6jd2m73J23ue
         cgww==
X-Gm-Message-State: AB4q+uGvnpsYOfm5pmtEl/z7c0yCxy6dUGz+taNQ/TpYrp8a5BqmYHaY
	i6ur96MX72AlCaHR+jpz0hxxxCfmiWf7gyv23YsJOR7aKRk2su8iulr1DVblaQ==
X-Gm-Gg: AZFdTZd8QKegCCYiNLI3XVehHcy32VnZIpfbvodzh4og/2Iz8z1quVQ0ZiVUIOgweDg
	mH3GXlraBIOxedSx6cYfSecx2tC708DIwSERqPUhQAGFUkfqza9TeIS65/WHpvxoNoKNAUixq+Z
	Dz55nWx7vZANS9LKOdZSSSX4QWdwEDvqCMOJb8arq692WtvBy4szuAxWZcMLzRZ3fj15kSOionI
	gwgjfraYe+V7sXSbwtgITnOb2CHABZI5ZVsFhAKx5FiHFtRMgqNxgaZihPQYf2nw2tSs4kOA3oK
	lh/DovtqGkkzG3GmT1Lz8OKh0kBhpTlNFXVo55xMJ7soicLPvRMb/mEjQb/Gzqd/eX+wjMT6Kfw
	0n4j5S65SOKnklRC5PMkkDD5EHlERZtjfTG9FsRyX/3E2iikmvhGwtLq6gQ8YCXoGZMP5bZrf2t
	IrjZB10nlQrIOnrvHRSLtb9rwNe+Czz+AccY8+w/SpWsNFFoLHoqqVDQVjFiVDMbAp2Vp3uhOv5
	KZRXEIyEpaJnsKbcP8pGxdJIX76jW3UXYjkhjWfhGTksjZ7Z1FRSaP+ciPCJZ4QgvXQdj41ZtqK
	ghAd29VYikbKU8eHmt8dgFHwIYKAO6NMy8xuqHmS7XBnapOSef7U1pp3X8DdhtyBCyGRNHhsEq3
	ABC7RFW4fBp/fXbMSQ20QWCCYaW/M1r4AOrp8
X-Received: by 2002:a05:6a20:2451:b0:42e:1cc0:452b with SMTP id adf61e73a8af0-42e1cc047d7mr3239757637.33.1797840261392;
        Mon, 21 Dec 2026 00:04:21 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm3319660a12.28.2026.12.21.00.04.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 00:04:20 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH v2] perf stat: Count CPU time for names containing a closing parenthesis
Date: Mon, 21 Dec 2026 16:04:13 +0800
Message-ID: <20261221080413.92419-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221065402.13743-1-luckilystar08@gmail.com>
References: <20261221065402.13743-1-luckilystar08@gmail.com>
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
Changes in v2:
- Run perf in the foreground against a separate worker, after checking
  its comm, and reap the worker when the test exits.
- Confirm the revised test also completes on dash 0.5.8.

 tools/perf/tests/shell/stat.sh | 33 +++++++++++++++++++++++++++++++++
 tools/perf/util/tool_pmu.c     |  8 +++++++-
 2 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/stat.sh b/tools/perf/tests/shell/stat.sh
index 7cd9999fd526bbd659c4578d80dd4b13b30ee5a1..01234830d262fa54a0ece8d12a8dd81e558b12c9 100755
--- a/tools/perf/tests/shell/stat.sh
+++ b/tools/perf/tests/shell/stat.sh
@@ -542,6 +542,38 @@ test_stat_delay() {
   echo "stat -D test [Success]"
 }
 
+test_stat_pid_comm() {
+  echo "stat -p tool PMU test with parentheses in comm"
+  if ! env LC_ALL=C timeout 5s sh -c '
+    worker_comm="perf (test)"
+    (
+      printf "%s\n" "$worker_comm" > /proc/self/comm || exit 1
+      while :; do :; done
+    ) &
+    worker_pid=$!
+    trap "kill $worker_pid 2>/dev/null || :; wait $worker_pid 2>/dev/null || :" EXIT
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
@@ -619,6 +651,7 @@ test_stat_detailed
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
 
