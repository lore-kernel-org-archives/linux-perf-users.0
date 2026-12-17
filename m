Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538550;
	b=tx3VihAcckPOWYIgSzCnQ+CYmdMpdsX0Ilh5p7S+YPHMu+ehoWc6FUaXo1q3e5HNlQR2
	 4kFu6PLBePp71g++0qL/CRy++K/chmrs70q3ux6p0mjm0/HppCFgf4TtU+BU7VCl1XKhD
	 737MyuE2Eq06hk+//3utkb77NkZ7z16tZroVjtOk0jbp+Qukuwpos2nusKMU9UntJdgo8
	 4YpgvTS+H+NclDuHleRWWZayHg6QnNlhL3OeKODtf9CnRBIgwaKBEwKUlDiVYdhXKsfAz
	 21nLvjZTPWf/sqvDJRiSkL7g1PWWjza6RGLZUK+eVDP8zK+ewKC3Xy1hJLS8coK/R3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538550;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wBIqV3zr4wNtnurXTeYPLIOYQ7fwrhJSv4PdiqcqZ2I=;
	b=VKaEhHjvcA/O9hznyOmCjZXp372dWzFiUaI2nXKyC34sBHM0g+Ri1t8ehZANzX+34MMC
	 UNN/lBI/FbUklnL8HnDC4lYm38lit6jZP6igTje57Uehc4bhsBGIWbFqfQ0JzJVzNHIEH
	 2Gaw59SasozqQlJs3CLnL3tn/hpDpTzJ3s1pPBr/ICaF/JNmWXyfdM8mCs+UBYuhuTqcv
	 7y2mF5ERTOpB4dopcniqPNiplFM6htJWFDnQgaoxXTd9SbMVpzuzwk+VuVW68VoSBNQca
	 WxE2CI9jB0JNaVOPZWyCNLqQU0EPTRW2OuGxeOSeADQ8cBzez7uYqN3CF5MsfLwl9ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR5X0LJu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA7F606A336;
	Thu, 17 Dec 2026 20:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DR5X0LJu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797538550;
	b=fF5IjLso8X3/uhgJEsfQi4rCMGja4ddAi6FDWNAFYwVAWQZ1O56tRNp1j0oz+kho7DqB
	 AVpn/YB3GYinWzWZlxv/LSLpRmNt7xUb0GtqlNhncLPtl/aDeCClqUrUGIj6YP0SUqSn4
	 vU21G4JIzkD+rWZXiaviYFI8+v+5MSIZ+wqnu9kF4CoftgtpDD5zq+vpTSrr5I92ihO2p
	 1pvj5gHNEwdpbryuMUTOgA4rbSd99sWdkH7fW4hUbCQKl3i89qSqlo22yyzHtnUkCxjpw
	 sC9goLh+aQgoSn0vs1Ia/L1K4oNaYZcU4NAK9nA2mHRfEIHW/MfbWT/t6zdfVy5N+Lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538550;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wBIqV3zr4wNtnurXTeYPLIOYQ7fwrhJSv4PdiqcqZ2I=;
	b=Lotf1FSR8dT9mU7JI5GLV0i4Gx/NBZ1TbqZMUbf5irkkY/eTwd6yDZSpOAuGHWdDOYYl
	 ZMUZbuJbLl2SPRlWL0oDZwY102febwqWJogYZYgBhhgo5HX+KvHp39PCy3KljSQCk15d+
	 Ay+gxABU3deMotGhf8kekZeRRACxxBE6ekUsGNuaqGnEZUg3wjSrVmLLbvl8rXOznQjHj
	 Jrcxrumapo+YCvx51ZWA9t3Q3aWSojga/JHOXOiNaHhctf7kM7KVXUpVWL0jvOnUtpBd0
	 /Nfg1FNXB8o+yWOf4v650qD3CvFmkuLfupvhN69nmzZGjv+bPg9eamRNipAaI5figGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB1E61F000DB;
	Thu, 17 Dec 2026 20:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538550;
	bh=wBIqV3zr4wNtnurXTeYPLIOYQ7fwrhJSv4PdiqcqZ2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DR5X0LJunVyAGxP6kdfNpYAAUZaCQnxCe9bPq8Malu3nH3bC14Lo71n+FmyVLDKGU
	 mJFH1Om+NbRKtZiBVC8VVFl4Qt7u8GcZ2/wJUJHV216VqgKmvKQi/xFTEmwCY+BL1G
	 0m/f51LCcZ7WZmLmVkm4b2v9N/3thvNPlU7ZKOMhOyNcyOzXreI9rFGN8qIo3jRuEe
	 zbs50Nzvq/K4mBKAwjy7h430juAOKWftDS07J7sja1xJ4jQOkBfY3nmHX1Xux+atgP
	 Fe4+q7GnIZKKLZXV2W5OSARNyYALZwFeps/GLm3cWUNwKXe/metAHAP/Z8uYBSi/Sy
	 u/Ct4FP4j4GDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 487B24127C;
	Thu, 17 Dec 2026 20:15:49 +0000 (UTC)
From: Jacob Lefkowitz via B4 Relay <devnull+jlefkowi.akamai.com@kernel.org>
Date: Thu, 17 Dec 2026 20:15:34 +0000
Subject: [PATCH 3/3] perf jevents: add Zen 5 CXL BW metrics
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
Message-Id: <20261217-b4-pcie-and-cxl-metrics-v1-3-8de65fab1d20@akamai.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3378;
 i=jlefkowi@akamai.com; h=from:subject:message-id;
 bh=cn5Vyvn9PIPM1AjfrShk7iW4eC/nSvEL4BoC1bmDmtw=;
 b=owEBbQKS/ZANAwAKAdLKfgzjwTS1AcsmYgBrJELyK1LoPv2kQcBUo7hxEkDvNk5qHKGzgAyqy
 mStk3julCOJAjMEAAEKAB0WIQQKFmVpIhg7hFI7scTSyn4M48E0tQUCayRC8gAKCRDSyn4M48E0
 tYY8D/9SHT4sq2QROI9CoFd5iTW0smet+n1J7ZTZlEDpaFZPDAVWqf4RykiCaxmwXyB7+Ij/Dvq
 k0ayqehSIE1X/JC4xU3aauoa58tF73zesztUFlhZX4/d9X86IyYBMRm+zW9SI8p0RPEoxdrY9zr
 jGwWH/TlkaAWzL7aTwQcWh4EGP6yHb4VDtLjF2NbfvQdj3B0fR5w/p+Ak7E1T0/8qdoO0xwAhaj
 9L/2LwqUxEvdNLBVu9V4TqbTdDWJn3I5Vjx8NKnzmBxVGzZF7yZ8XZkgurXfncj2EJ5ce1RRm0u
 bPFtNmAvotAqe4Uj0LJCsQcrldL3yqjDXBdW7TBKUnyoZUUDJzrvbuAnB4IifZAlymwcFOza23N
 eoZT74gziTiXuPZCxnFtiyEN3asalkEwGbJmdDLcMP5ZPTJj1spA10X6rXG0oskghzFURJKjCps
 U80EsgoFBOPcpqPtxu+SvPWMLIzytZROzdGmaSmQgzYidEEJGQtdm+EWJKXCSXA3ucssGNntXW3
 Gjt+zfgmv/RpzkbYCsVnAUKdtLAWlVpDhUIYC7Yxs3M90Z4Ztfs71GtxxaJD3J09F5QA9AIqGSu
 WEQ3qLzyDGEt5r13uoPXqVBRuh+dMzzg4J93VDy3R+Q4ZE+93ofFw8tblhmywffFOm6Qp+AzaZ1
 zAY/MwiD7AjP+/g==
X-Developer-Key: i=jlefkowi@akamai.com; a=openpgp;
 fpr=0A16656922183B84523BB1C4D2CA7E0CE3C134B5
X-Endpoint-Received: by B4 Relay for jlefkowi@akamai.com/default with
 auth_id=1357
X-Original-From: Jacob Lefkowitz <jlefkowi@akamai.com>
Reply-To: jlefkowi@akamai.com
Content-Transfer-Encoding: 7bit

From: Jacob Lefkowitz <jlefkowi@akamai.com>

Add package-level CXL memory bandwidth metrics to amd_metrics.py,
targeting specifically Zen 5 processors.

The list of metrics added are:
- lpm_cxl_mem_bw_total_rd
- lpm_cxl_mem_bw_total_wr
- lpm_cxl_mem_bw_total

Each directional metric sums the four Data Fabric CXL links data beat
events and divides by the duration_time to report socket-wide bandwidth
in MB/s.

The way in which we measure the bandwidth comes from Section 8.1.3.2,
the beat size comes from Table 172, the measurement procedure comes
from Section 8.1.4, and the four CXL instances to sum over come
from Table 169 of PPR for AMD Family 1Ah Model 02h, Revision C1 Processors.

The metrics were tested on hardware with no CXL devices installed, but
they report as they should in that case.

perf stat -M lpm_cxl --per-socket --metric-only -j -a -- sleep 10

{"socket" : "S0", "counters" : 1, "MB/s  lpm_cxl_mem_bw_total_wr" : "0.0",
"MB/s  lpm_cxl_mem_bw_total" : "0.0",
"MB/s  lpm_cxl_mem_bw_total_rd" : "0.0"}

{"socket" : "S1", "counters" : 1, "MB/s  lpm_cxl_mem_bw_total_wr" : "0.0",
"MB/s  lpm_cxl_mem_bw_total" : "0.0",
"MB/s  lpm_cxl_mem_bw_total_rd" : "0.0"}

Signed-off-by: Jacob Lefkowitz <jlefkowi@akamai.com>
---
 tools/perf/pmu-events/amd_metrics.py | 47 ++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/perf/pmu-events/amd_metrics.py b/tools/perf/pmu-events/amd_metrics.py
index b05a7ae4b1a2..1d57397a3ea0 100755
--- a/tools/perf/pmu-events/amd_metrics.py
+++ b/tools/perf/pmu-events/amd_metrics.py
@@ -603,6 +603,52 @@ def AmdDfPcieDma() -> Optional[MetricGroup]:
     )
 
 
+def AmdCxl() -> Optional[MetricGroup]:
+    """ Data-Fabric sourced CXL metrics """
+    if _zen_model != 5:
+        return None
+
+    unit = "6.4e-5MB/s"
+    read_prefix = "local_or_remote_socket_read_data_beats_cxl"
+    write_prefix = "local_or_remote_socket_write_data_beats_cxl"
+
+    total_rd = (
+        Event(f"{read_prefix}_0")
+        + Event(f"{read_prefix}_1")
+        + Event(f"{read_prefix}_2")
+        + Event(f"{read_prefix}_3")
+    )
+
+    total_wr = (
+        Event(f"{write_prefix}_0")
+        + Event(f"{write_prefix}_1")
+        + Event(f"{write_prefix}_2")
+        + Event(f"{write_prefix}_3")
+    )
+
+    return MetricGroup(
+        "lpm_cxl",
+        [
+            Metric(
+                "lpm_cxl_mem_bw_total_rd",
+                "Total CXL read data bandwidth for accesses in local or remote socket",
+                d_ratio(total_rd, interval_sec), unit
+            ),
+            Metric(
+                "lpm_cxl_mem_bw_total_wr",
+                "Total CXL write data bandwidth for accesses in local or remote socket",
+                d_ratio(total_wr, interval_sec), unit
+            ),
+            Metric(
+                "lpm_cxl_mem_bw_total",
+                "Total CXL data bandwidth for accesses in local or remote socket",
+                d_ratio(total_rd + total_wr, interval_sec), unit
+            )
+        ],
+        description="CXL Memory Bandwidth"
+    )
+
+
 def main() -> None:
     global _args
     global _zen_model
@@ -643,6 +689,7 @@ def main() -> None:
         Rapl(),
         UncoreL3(),
         AmdDfPcieDma(),
+        AmdCxl(),
     ])
 
     if _args.metricgroups:

-- 
2.53.0


