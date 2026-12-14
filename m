Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260566;
	b=FPvAENSvu0GBFzTpZDGblZRDs9/K86Et9ZKiSL8YsOBa3CLRz8M/4XaIU6Akb9VKMlDO
	 NjZ3jPfuD7ZWdVnkSnfELorcEmRU2y+7Xleyt4UNQTdwiXmAtINMiBzs8hvuEU1T26GD9
	 QQeM32UT43kbAhfC+NSLpeULS/Gg+eeUY7I82wC/1GXQd4YhWeIYYtfWF1IkRg+xRdP7/
	 I6GTtNpLJwfca0Li7rK50sb3I2oCnP46zW3iiLud5AKAbjtKK2z2oY92os7k4k1oZX2jp
	 sfel1fmt/QGzpaT+/MDyKlSFcI4KQ+UFCPCt9k0hqqrwO+hqlHchsIAE/INhTcNHrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=YjTBI/ebppku5H2b4/Ho9p508enb7kK61Z8u7SCy4i0=;
	b=K5JsScl+DHgFcUf3zZ/J4TTNZE9VxieT0y4Al90zafpRNjo9Mn2cRBENvB5oksQO0ViH
	 DDbY/pE0bux76VDqP4rJ++suZvYdYhFhTIjIZp10kciGThOeSVvl/zgHkBSNcIO0bocEg
	 GwLe1foqR3GGVeCAmv7kC9v/lBcpf/K5m7tN6R5Y8l6t/dDJwoSH36gG1O/f/zEMKeS+l
	 0P7Qu/35drbP0DwjEp/pzWWZHivhWd/009Y1NVThc0lrmqm59N9zDLesjCBXzedsV2gft
	 soSzBqhs5cU7yuqTqGHn6zztMu9J1tLjcGlOEk3hqtKxRK5QKh1TQUBi4x95c/lL5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cM0R3tQV;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F07560A3802
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F07560A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cM0R3tQV
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so2053447f8f.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260564; x=1797865364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjTBI/ebppku5H2b4/Ho9p508enb7kK61Z8u7SCy4i0=;
        b=cM0R3tQVJMKErEcKJsafi0D32fdV2QlctsOSsT5zbuB0jAEOqq3zQmf3geolEF0uBx
         XBuOb5NAcieKbBiYsUFa1+rD9nPOyL2J1ezwNLKvC/xtKJ5Pai+hKFt/cUUQHgr22GrL
         USSBRd2KncKpNof8djIeji3QGt96aYEAZzKBmeXCf4WPukwLfFPgahHqEu+zy9M81CVS
         /XYqrjfdNXLmlFf/FXpN7ELd5XOzFRfc8GLDe4gkOdBlnaVlPk02fJ561ErrplfDTzjo
         AnQC23989YphrUJVTYtEeUlnfZP/2hCO5e3zLtCLOUIzI7ax5cqFNKOEZi919VN7Qv0E
         AHBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260564; x=1797865364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjTBI/ebppku5H2b4/Ho9p508enb7kK61Z8u7SCy4i0=;
        b=KggEM7QTwfQufBnf3Vxqy26FBOPFSKJNxevzI8wxJKSbeZZcu9Hfhq3yAxhL64p/Hx
         gwZGz6KJrTqTDiwMBowoDli2TRCdME+Yfttp/de7IeuSlAeKiqDXwvRLA47ZK9Roghuw
         1bMynU7d4CmIPRm/DwtHd36IxhqRsv99mqrmTCowZkj0tiZTJCWOhtOup58AiWdXwrXy
         XSEBy9ow9ryKftF/7oGGUh1vYhTi9IU2pDNo1QFCilLDDqTuyyRQmop6D/y2FPDZ0103
         ZOpwhfqvJKk8OsZlNeeXNBL6vGZ/3yHpbkQKiZ/goU2ak+VOan5v1h/ZrIaD7Qe6UQ0i
         n7xw==
X-Gm-Message-State: APuU4Z8XUMyxdChrp0cG8PPXU9LgVRpymjRZUn4yYuexZRlKVLMdZSps
	IqVmdARdoP9fZAR3t+HtlkYk/CCBJoK3slsXaVLrWRzEoL+5yuHxZ/3jlgCJ7BWffU/LgO92YZi
	8J+g0
X-Gm-Gg: AZFdTZdFPGpV9IwwKjPCKHYJ4jOfYu2LWz3JlowjAmjel4hyqrKrRzQ5w5lD2xtUGYa
	xiD3DVRQduGZNLlOLKK97cGmBur5zj31c7GR+pmMwp4MzNL27sQGztd3YSCyHK7tSg0CDTxWl1B
	OdduEI0EsyTdbhfIa+xoGDnXOW0QPK6u7hgAYgb19grLonnuKNWZG1yJny7ejOdWtrqscWBDp1o
	tFr26yDRbUeElem1V9fXo4iQ4YaONDO0rcdhiZ2NuIK/3DtsJMCOI10z1AfZyd4olAsnUYdF1dd
	o4IubzvHbNXm7WSG9DNq8jHTUqM0QxXYx6sAF4egTrCNzgz/s1Po/chZVIc3GUSXf9q+4QpI4d9
	t173hbOwWbaUCgebTtBsCTiCPb8s8NXuGMNpB/vjMhM35RDM6XB0dTuRNTh4KIUd0xqMXWrfYok
	P+kYrfjqoH2lfv0T6DH1VjbT9vHtvXDaGuRZIME5WVHDy5RsDUSD8CbjBNHge9AyyI+xGIP69LH
	uapxpOt3A6lXLIy4cfOgHOYid18n1F042xIXI/GyZbPDhjBqni0Yc1b/XWcwcj9g6l+EH1aB5Ih
	VA5DcqMabaSzIq2UtP8gGtbV6Ck4jSXT
X-Received: by 2002:a05:600c:840d:b0:4bd:8802:2e55 with SMTP id 5b1f17b1804b1-4bd88022f24mr27671105e9.32.1797260563487;
        Mon, 14 Dec 2026 07:02:43 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:43 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:38 +0000
Subject: [PATCH v3 33/36] perf test cs-etm: Test trace is ordered with
 context switch records
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-james-coresight-jit-v3-33-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Enable timestamps in the context switch attribution test and add an
additional check that decoded samples are output in order with context
switch events.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../tests/shell/coresight/context_switch_thread.sh    | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/tools/perf/tests/shell/coresight/context_switch_thread.sh
index 2b9c44b86c59..59ea1ed1c315 100755
--- a/tools/perf/tests/shell/coresight/context_switch_thread.sh
+++ b/tools/perf/tests/shell/coresight/context_switch_thread.sh
@@ -55,7 +55,7 @@ mkfifo "$cf" "$af"
 # Pin to one CPU so the two threads alternate running but record into the same
 # trace buffer. Start disabled and use the control FIFO to only record the
 # workload and not startup.
-perf record -o "$tmpdir/data" -e cs_etm/timestamp=0/u -C 0 -D -1 --control fifo:"$cf","$af" -- \
+perf record -o "$tmpdir/data" -e cs_etm//u -C 0 -D -1 --control fifo:"$cf","$af" -- \
 	taskset --cpu-list 0 perf test --record-ctl fifo:"$cf","$af" \
 	-w context_switch_loop > /dev/null 2>&1
 
@@ -65,5 +65,22 @@ check_samples
 perf script -i "$tmpdir/data" --itrace=b -F comm,pid,tid,ip,sym > "$tmpdir/script" 2>/dev/null
 check_samples
 
+# Decoded trace should be output in time order with the context switch records.
+perf script -i "$tmpdir/data" --itrace=b --show-switch-events -F time,event > \
+	"$tmpdir/script" 2>/dev/null
+if ! awk 'match($0, /[0-9]+\.[0-9]+:/) {
+		t = substr($0, RSTART, RLENGTH - 1) + 0
+		if (t < last) {
+			printf "Time went back %.6fs: %s\n", last - t, $0
+			exit 1
+		}
+		if (t > last)
+			last = t
+	}' "$tmpdir/script"; then
+	echo "Trace was output out of order with context switches"
+	cleanup
+	exit 1
+fi
+
 cleanup
 exit 0

-- 
2.43.0

