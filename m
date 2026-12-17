Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538550;
	b=HAjot+gnowSk+iCePrZ+7h6XosqmIyg5KA4O3LW60m0AGlVWVo3tjluQlo2ghdmarh3m
	 3iFN/DqcUhVbezK1KSz3rjGxvhJf/wWscVMzV5IkQgqh7xROpBkmWBaOufABN+Q50M/DW
	 k7opCx++RFxSVRgp0404CVOypcztA4d0msZoVX0RdL6cIdXzhGbrxsXYf5AumBB1PWYqI
	 vFxZ28YIXJ97y+vEW4wrPq65ZGSBikMaheH+K/Vx8O7XJO7gIde39s+O8/82p62a5F1G5
	 8H8SEgiomVyLD7vHl6ablc4518DtA574pfvgEmXTNxVwu0FenhEXYfDtJNB3EJBiorg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538550;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRGKY9cSVBNz7BVu3jpE4UCTzHMFd2JCrJMdyNpSSDk=;
	b=pNJyDeo2bLFcGjf9TtpCUaXwnktuoU8QPd/V7NBJ3ObBMd3iujZ8h4qrnsHOgwYTwpBZ
	 cA38HEcGIVmWTx1Ty1DiyMpqf7TlxTt2kcfyV7CgXGw6b0kKpBXsX0F7RH5udFC3njN1E
	 sX6/3iFKBXlW2mJi+Qcu+TDO/oyrwyCwkw4S6uY1BZRDedYszvFifJ2CyE21Sd3LzRa5J
	 kgiqIZPI45/5819P+Xumwi6v19saztoe3nLaM6Eq3iRXBYKZGBEuLdWEMYmfcWogtrDZV
	 Rz1fZifUqLFyCaaa91Aj2hYg+NtvDsoTiUrDmnUWsU9gpq3NNZu2Szh61Np/QLnLowg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1O9cGl9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8F7606A31D;
	Thu, 17 Dec 2026 20:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1O9cGl9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797538550;
	b=UDKSllI84Y1fWtkVheKa2tPzx2iq65AQ1q+lZIqbksXNcAk97ZSpdUuMQklVKWrFKg8q
	 tSygvFS8tYUS+MaPPYDwEYOPGFZEpkdZs0uBl9g7qjZ6TOrG716SK2TlTf7VSYX6S6DJ5
	 qlhh2db/rPlbC6UAbBkdYXL6m5Z7cuWL5P/JUh5h+UVWfOho4h2mJuURIpbHsH+0Oyprm
	 Qb11MWsA/bubHribZ4+LV9otKqq8diW5VrTlkSkcEn70q8CByQUCLvP1T2JhQ6iKdyJr1
	 vkMGceuk/8BsgqVOvyD3wxd205gShWIGCHJDP5M55X9JJcdmoaGNIAmU+AaU7R3x3jQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vRGKY9cSVBNz7BVu3jpE4UCTzHMFd2JCrJMdyNpSSDk=;
	b=PlyrkzcsEijGHcqVLbaOLjvEeja3weIV7sQcWKoL18SIML7kLnVPw5REa5yiU6dotQ+C
	 l4NkLw7zsKqTuj+c8N6LHgZ9rz71vUNTjJUKg0r5Hw2jSD//vGYy5a27dqBEOILOANtf0
	 FRmQuQvJjklbq21Mg23tNjWkqClrI4pgHKBtYFrcmSAjfa/cIrao2+xLIPeDFKeuqI3+c
	 64jB+xKP3d+0ypkaPaHOVb1dYxV3bIEJu1OQyqs+MdVnaV23O3vm9IB0rIaOw4+KlRHah
	 KAZZaniR9K3ztTq6kusxNLbAer5mXxLG9NwWK+l0ve7QqOPYB3gx0ajfLSGu9Fmgt7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 534711F000E7;
	Thu, 17 Dec 2026 20:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538550;
	bh=vRGKY9cSVBNz7BVu3jpE4UCTzHMFd2JCrJMdyNpSSDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L1O9cGl9N3JzbM4Cu+BdhhpyoMLax4DxJ8QJ56me1t5T+N/8Og51qgwnR3a892Alj
	 SiFNmCPvv+d73cxpdWC84gScrKgic40vRfscxiW5Xy0A9bO7rDJq7j+3k693ShjO0Z
	 VWY78gnoYRYYBIC9K15WFfET5YDdeITn2Bxhg4dosYi3OoUzaxIljk9DMl5eRtvW7A
	 ygTAsdrGKQUvfHrQSmB5m9LK6ZY+iMfOOGG1ybU68ShuSBZGRjPtcQ2aaKOZfCy55Z
	 /9UiRv9KRZX89QZzNfmKDz5VsV94NPa6/S2d2dD/E040BUENxnnEZuR2iP0uMHLpTF
	 KfBwh3GCePxiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4C1D41258;
	Thu, 17 Dec 2026 20:15:48 +0000 (UTC)
From: Jacob Lefkowitz via B4 Relay <devnull+jlefkowi.akamai.com@kernel.org>
Date: Thu, 17 Dec 2026 20:15:32 +0000
Subject: [PATCH 1/3] perf jevents: add Zen 4/5 PCIe DMA BW metrics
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
Message-Id: <20261217-b4-pcie-and-cxl-metrics-v1-1-8de65fab1d20@akamai.com>
References: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
In-Reply-To: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mpelland@akamai.com, bchaney@akamai.com, jacoblefk@gmail.com, 
 Jacob Lefkowitz <jlefkowi@akamai.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6751;
 i=jlefkowi@akamai.com; h=from:subject:message-id;
 bh=mHBGT1oaep5CkRSUWdqiNMhXLWQDGmGXrNOU+z5zXmE=;
 b=owEBbQKS/ZANAwAKAdLKfgzjwTS1AcsmYgBrJELyRopcoVPoqlK1oemeV2N4Q1ETu5RQitiK0
 rNHONApXUaJAjMEAAEKAB0WIQQKFmVpIhg7hFI7scTSyn4M48E0tQUCayRC8gAKCRDSyn4M48E0
 tQeyD/0eyIS3/N9eANZWrM+dfolo7QPKDNfm4W5A6mMF9mKEo6frYIau3jJiAoetrP/F5uczaSr
 S6NLUEgZxTQLnm5yx89CZD/+C/Hh3SGoJVNJq13v/jlgx3YfvjZ8KByEAMlEf4W9heowuLwp6N0
 8227f/S6ylA6P27y4vCgyr0YyGr3jSuWvcdbY/5nuil5W0ecsN/uU3kAA0Rd2xU/WX0l7JZpq2Y
 xIBJEGcAIxFSqFaRMAg27HECNRtVe1ifGnQDNAwpx3sqVLj4jkzjmJe98IOjVh2EDaNbjDQ9uMu
 1bn/wFqmRRBbbvLb+7yOkeD3pQV89vAG3zcgrCYBzuTgDNq/lCZeTfRrJKaTBa026lkqolxYKZW
 ESVkN64ogoPMDVJ8mAOZ63/5RCoqvJs5gzd+I8a8F1jiGbvG1bAXx/EowPOTAuaV/C5FNelyptK
 ngU7jDwB75YEDYvPO24qdg7AbxjtmkQ5Aw8okyOzZgjoTftJ5vkgfCUP3a+2lmfgXyJcNL3Qpn/
 Bkm1CSEw2lf3TPG+Oya/qFhDJub8jDcncItsoCTWVp7tLuku3KYtaMdwVAXaAyz9M0zDfIHXpE5
 H5eMx96x81fU4V0d3iSLFedksQHvuS5izb1cZJwmxAZMYpdVWvfph5ZLl60QDaEryfLMjdNIk59
 Mz311H63mb9YETQ==
X-Developer-Key: i=jlefkowi@akamai.com; a=openpgp;
 fpr=0A16656922183B84523BB1C4D2CA7E0CE3C134B5
X-Endpoint-Received: by B4 Relay for jlefkowi@akamai.com/default with
 auth_id=1357
X-Original-From: Jacob Lefkowitz <jlefkowi@akamai.com>
Reply-To: jlefkowi@akamai.com
Content-Transfer-Encoding: 7bit

From: Jacob Lefkowitz <jlefkowi@akamai.com>

Add metrics for PCIe DMA bandwidth on Zen 4 and 5, based on the
Data Fabric read and write data beat events. Reads are device
reads from host memory and writes are device writes into host memory.
Each direction is reported in total and split into local-socket and
remote-socket traffic. Zen 4 and Zen 5 report the same events, though they
are gathered in a different fashion (same underlying event codes with
different names but similar descriptions).

The exact list of added metrics are broken down below, with Zen 4 and
Zen 5 sharing some metrics.

Zen 4 and Zen 5:
- lpm_df_pcie_socket_(total|rd|wr|local|remote)
- lpm_df_pcie_io(0-3)_(rd|wr)_(local|remote)

Zen 4:
- lpm_df_pcie_socket_(rd|wr)_(local|remote)

Zen 5:
- lpm_df_pcie_io(4-7)_(rd|wr)_(local|remote)

These metrics were tested only on a Zen 5 machine with a pcie-heavy
workload, where we wrote and read from an nvme driver. The results of
the test are below.

perf stat -a --per-socket --metric-only -j -M lpm_df_pcie_socket -- \
sh -c '
numactl --interleave=all dd if=/dev/nvme0n1 of=/dev/null bs=1M \
count=20000 iflag=direct &
numactl --interleave=all dd if=/dev/zero of=~/pcie_test bs=1M \
count=10000 oflag=direct &
wait
'

{"socket" : "S0", "counters" : 1,
"MB/s  lpm_df_pcie_socket_rd" : "0.0",
"MB/s  lpm_df_pcie_socket_total" : "0.1",
"MB/s  lpm_df_pcie_socket_wr" : "0.0",
"MB/s  lpm_df_pcie_socket_remote" : "0.0",
"MB/s  lpm_df_pcie_socket_local" : "0.0"}
{"socket" : "S1", "counters" : 1,
"MB/s  lpm_df_pcie_socket_rd" : "2409.8",
"MB/s  lpm_df_pcie_socket_total" : "4766.7",
"MB/s  lpm_df_pcie_socket_wr" : "2356.9",
"MB/s  lpm_df_pcie_socket_remote" : "2363.4",
"MB/s  lpm_df_pcie_socket_local" : "2421.3"}

Signed-off-by: Jacob Lefkowitz <jlefkowi@akamai.com>
---
 tools/perf/pmu-events/amd_metrics.py | 110 +++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/tools/perf/pmu-events/amd_metrics.py b/tools/perf/pmu-events/amd_metrics.py
index 42569b9153f4..b05a7ae4b1a2 100755
--- a/tools/perf/pmu-events/amd_metrics.py
+++ b/tools/perf/pmu-events/amd_metrics.py
@@ -494,6 +494,115 @@ def UncoreL3():
     ], description="L3 cache breakdown per CCX")
 
 
+def AmdDfPcieDma() -> Optional[MetricGroup]:
+    scale = "6.4e-5MB/s"
+
+    def df_rate(beats):
+        return d_ratio(beats, interval_sec)
+
+    def ev(loc, op, n):
+        return Event(pattern.format(loc=loc, op=op, n=n))
+
+    def df_sum(exprs):
+        return sum(exprs[1:], exprs[0])
+
+    def df_metric(name, desc, beats, where):
+        return Metric(
+            name,
+            f"PCIe DMA {desc} bandwidth {where}.",
+            df_rate(beats), scale
+        )
+
+    def df_split(name, where, rd_l, rd_r, wr_l, wr_r):
+        """ Generate a complete list of local/remote rd/wr metrics """
+        return [
+            df_metric(f"{name}_rd_local", "local-socket read", rd_l, where),
+            df_metric(f"{name}_wr_local", "local-socket write", wr_l, where),
+            df_metric(f"{name}_rd_remote", "remote-socket read", rd_r, where),
+            df_metric(f"{name}_wr_remote", "remote-socket write", wr_r, where),
+        ]
+
+    def resolve(count, prefix, label):
+        """ Normalize the event information for either zen4 or zen 5 """
+        return [
+            (f"{prefix}{n}", label.format(n=n),
+             ev("local", "read", n), ev("remote", "read", n),
+             ev("local", "write", n), ev("remote", "write", n)
+             ) for n in range(count)
+        ]
+
+    # IOM and IO events count the same underlying hardware, they just do so differently per
+    # generation. The exposed metrics will normalize this to expose the same metrics on
+    # Zen 4 and Zen 5.
+    gens = {
+        4: (4, "io", "IO Root Complex {n}", "{loc}_socket_upstream_{op}_beats_iom{n}"),
+        5: (8, "io", "IO Root Complex {n}", "{loc}_socket_upstream_{op}_data_beats_io_{n}")
+    }
+
+    if _zen_model not in gens:
+        return None
+
+    count, prefix, label, pattern = gens[_zen_model]
+    units = resolve(count, prefix, label)
+
+    unit_groups = []
+    for unit, where, rd_l, rd_r, wr_l, wr_r in units:
+        name = f"lpm_df_pcie_{unit}"
+        unit_groups.append(
+            MetricGroup(
+                name,
+                df_split(name, f"at {where}", rd_l, rd_r, wr_l, wr_r),
+                description=f"PCIe DMA bandwidth at {where}",
+            )
+        )
+
+    _, _, rd_ls, rd_rs, wr_ls, wr_rs = zip(*units)
+    all_rd_l, all_rd_r = df_sum(rd_ls), df_sum(rd_rs)
+    all_wr_l, all_wr_r = df_sum(wr_ls), df_sum(wr_rs)
+
+    # Technically, we can have Zen5 use the individual local and remote events and sum then
+    # individually, but that would mean multiple metric groups will multiplex by default, so we
+    # use the combined local_or_remote event to prevent this scenario.
+
+    # Use combined local_or_remote metrics on Zen 5 to prevent multiplexing on:
+    # lpm_df_pcie_socket_rd, lpm_df_pcie_socket_wr, and lpm_df_pcie_socket_total
+    if _zen_model == 5:
+        all_rd = df_sum([ev("local_or_remote", "read", n) for n in range(count)])
+        all_wr = df_sum([ev("local_or_remote", "write", n) for n in range(count)])
+    else:
+        all_rd = all_rd_l + all_rd_r
+        all_wr = all_wr_l + all_wr_r
+
+    name = "lpm_df_pcie_socket"
+    where = "over all units"
+    socket_metrics = [
+        df_metric(f"{name}_total", "read plus write", all_rd + all_wr, where),
+        df_metric(f"{name}_rd", "read", all_rd, where),
+        df_metric(f"{name}_wr", "write", all_wr, where),
+        df_metric(f"{name}_local", "local-socket read plus write",
+                  all_rd_l + all_wr_l, where),
+        df_metric(f"{name}_remote", "remote-socket read plus write",
+                  all_rd_r + all_wr_r, where),
+    ]
+
+    # upstream_dma_{read,write}_bandwidth_for_{local,remote}_socket.
+    # These metrics exist on Zen 5 already.
+    if _zen_model == 4:
+        socket_metrics += df_split(name, where, all_rd_l, all_rd_r, all_wr_l, all_wr_r)
+
+    socket_group = MetricGroup(
+        name,
+        socket_metrics,
+        description="PCIe DMA bandwidth summed over all units",
+    )
+
+    return MetricGroup(
+        "lpm_df_pcie_dma",
+        [socket_group, *unit_groups],
+        description="PCIe DMA bandwidth",
+    )
+
+
 def main() -> None:
     global _args
     global _zen_model
@@ -533,6 +642,7 @@ def main() -> None:
         Idle(),
         Rapl(),
         UncoreL3(),
+        AmdDfPcieDma(),
     ])
 
     if _args.metricgroups:

-- 
2.53.0


