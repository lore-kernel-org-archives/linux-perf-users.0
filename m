Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797636387;
	b=geCznPrDHo1wrbjriq6OSI/C0bMvc5kdG0Eld/rRv4yMx8milWejFxwrv6PrtFndFErX
	 F89lVwkbsVbtejhpX0AZP4fQOEfCobLLAvFfs+XVZxVAEMj3NDYcCKRitzj1df87rAdUv
	 VQd2BkEpccQihwa9vv76z9fSFhlk9eukKfcP0KPFdcVobWQO/OgPAgH8fokhHXy20W908
	 MIza9NvXdoc/zYBvv75UGPzVJNlPkdyuZUQTZdfCUtCmBJQAoRKdorM23sN4Y1gCsrhVG
	 ImxuWkk/6GmgoFU1PPBNnGjoptWCfjV0WQc1mbtrcCLIkmuGZ/01eUP57OrkjQeGn9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636387;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GoQyHWdusezgXpoeRS3H58ZyeM0QCJMLQSq7/Vg2XwQ=;
	b=LPfY5RZU9VhwM5wydEKFhgc0p6vQzOVTqOIicNkQDjD2FpQgzeKFAJE4lmiBHvtAZSDa
	 7gc1UCfkeWT8SC+ObjtMwzySIHx2f173w5/Cl4O29DaRaecBLZwoP/IP2fyA9QwvnHXbU
	 F50H6K/g8bqVofqotehDZqjSOitDyldODjDRJWvHnL6k2aqu4zxtJIGU6oassy+9+ta7b
	 kwMmBx8cuwoNCNol34Vtl4/ONGXyxyEHp2e+kvr4TWbJ/+A6lA1B2rWvaZHwaiBs3I5jd
	 s/De2itTAtZChLY1TSnBBwGNehEVzVEenH2tRrfQvnvxkInUz1Yr9jNkuqbNptT+q6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIlN8HyK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD52606A32D;
	Fri, 18 Dec 2026 23:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIlN8HyK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797636387;
	b=cTxYKQS+lMCr1/1sYeNQOisyOYlC6YlVTpssIa3ZG5H2DfZxMyh8l0XSO70LnMT7t3NI
	 Y7EarpJ3mBzjsDhTv9+VAs7SOlu8SDFKOuK5EPnfz7IuRivhCF7jOlhZ+y8/1bQxLbh55
	 W7tibnYBJ9FnGcCCbqwIVY6tMTrEyYRZd8NHH8KvbbVitajtIGUHuX77/tksLvAKlrDHl
	 3F7YD9OHJvpZvHpDKUqF/RC52Da+AUQifDAyFsyhENvWQGZsLmrHwqAsBHjsbBpOyLsCz
	 xGROQiAA2EtY+eHWngbfUN8RQuIEMK/SHXSaXfhoepxLKWfE70TeqGg79c0JmxARMFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797636387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GoQyHWdusezgXpoeRS3H58ZyeM0QCJMLQSq7/Vg2XwQ=;
	b=VasZaLUfYjBJwLT3CHtnCdzzuPGi15ScjTOiECB+u+/qFkZpv2tBfN/DQcxuGPVBA09p
	 DhNSHFXY2HNSLJ+wk84IFZTwskGIapA1h8D8un3bWZh89VvVql1qRF5Dmlk8JI2/q7n8U
	 59SyIRMJCaePWXOJC1kuMGYRJkPR537ODWv3e4TS1bignx9rXbJ+FNyQ2p1iN8ozOA+Yd
	 3lojTJnKd4CSsbpo2xZFSoLmxPQEooJzaNPS3ukeB5bn4CMEgLLLgE7gZu3lF1/2xueJb
	 9v6UwP7yvoBHc2chtyQtCyLW1WFVgTO77NJbCm9xnF5/141cN4Qa4p3yf6KHEMCyAUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73AA51F000D9;
	Fri, 18 Dec 2026 23:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636387;
	bh=GoQyHWdusezgXpoeRS3H58ZyeM0QCJMLQSq7/Vg2XwQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NIlN8HyK7mOaJ3ID9qDtT4l5NzZeMP4VTYGOgTXYI3undIq2Be4Ca72Hpj7Zm3mOJ
	 OMdqqXRcebQh8TbGUlsMweHsZFIK2+7ONUbRRyk/FY2HgDdMnWj6zVGoVs5O08BYlZ
	 u9hJxW0hUaMN12r0aYAvFpSYOqq5ii8t39LmNrgoeKObYlnGkUoWRq+wy83wz1D3wJ
	 8QvyZcLZoanyM9/KZpG1jZjO9RgLakVkG/hVIcic846VLNNwO/KUdK4aKZ/hP6GIQb
	 pK56BfH/JNe2gOS1e1Q5BNEcX2AUMRhu2DL4PIT/3PILLs9kVCbKDjY/rfvspZQ3jB
	 lJVEMqYMjhCMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E47B655574;
	Fri, 18 Dec 2026 23:26:25 +0000 (UTC)
From: Alireza Haghdoost via B4 Relay <devnull+haghdoost.uber.com@kernel.org>
Date: Fri, 18 Dec 2026 15:25:56 -0800
Subject: [PATCH] perf machine: Account for arm64 leaf_frame_caller in
 max_stack limit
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
Message-Id: <20261218-perf-arm64-max-stack-v1-1-3fb0b5854075@uber.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm3CDIjgVYyLcfzBakDSoiEh3
 N0Rlt/ivYUMKjA6ZwspvmLyHhLcIaP4CEMHlnsy+dxXzruaR2jLQfuq5D7MbFOIL/axRnFCU5T
 NkVI6KlqZt+3luts+tyfi9H/Ruv4AKXrszXgAAAA=
X-Change-ID: 20261218-perf-arm64-max-stack-2c8e37e93495
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Alexandre Truong <alexandre.truong@arm.com>, 
 German Gomez <german.gomez@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alireza Haghdoost <haghdoost@uber.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2567; i=haghdoost@uber.com;
 h=from:subject:message-id;
 bh=iQyrwVZfPEBkulIzq9eFBrVOoX2jnfy6SXX58g2ZXpg=;
 b=owEBiQJ2/ZANAwAIAVNlBDxl2ALYAcsmYgBrJcEhwlYtAavZb6zp/sGC5HXbjtBt53Nrb+l/s
 wye895gf4WJAk8EAAEIADkWIQS5+sFL3gX/8PrA0S1TZQQ8ZdgC2AUCayXBIRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQU2UEPGXYAtjCrw//U+ETCXQ4oGbAE7Ax2hSwox9eR+72vc4
 rDc32HOwdKgPj5Q9Io7d9D8T+kQfsVcF9ji8DQBsAF5DXOqsz5IisyyTV7/PqsyscF8YZnlwpNB
 P1DO+cKH+E27kikJf+L+z6cL7XcIcUyL6Gq9ga8Dz+wc/F1rNMLaw8Kat9kj3MdypzD8twH6cAI
 uSMUl3n6Y43XkxlYpZCeV9zQZLRHHNP7D84ObYnH7o2SovcsGYZkx110jhsuoX2gZLPPEyBvb2x
 VoMYTcu7PdOyuD2cBS9rNLfi0UMl1dQDwRHMlxEw/bbI29w5+k/9EyplpVxTWiUERfMsAJolL+a
 Erapr7sez40n/7PewapNzHpfwMEpv0BIeaxknBr6CbHPRlSbuX/Gm03LSa5ctaz5c96suFWk2Eo
 kjW/3HvcvVohnvBLx9s8RMiYbJHuUkxClJqaAFpYlCzfEq18TEOmTii3Cr+KeBP7smYlhDUMdLF
 1lkP3gf2zsYlGalgDMEtBB7D1lP1HDXiikumW4OTDltM8AE6cW+TnWgTLwjFcsVPo+KZwqzQq6S
 falIDXkFe6kRmUhzzry9QlJulJSBGfcDX2HjrYoOW0itLywuUXES4smDoXH411pOWaw1G0k+BoR
 lOn2ych8SXm9d2JVJrKF9oF2B4IauvQF7MwR5wxuCZmxTczT7/0k=
X-Developer-Key: i=haghdoost@uber.com; a=openpgp;
 fpr=B9FAC14BDE05FFF0FAC0D12D5365043C65D802D8
X-Endpoint-Received: by B4 Relay for haghdoost@uber.com/default with
 auth_id=764
X-Original-From: Alireza Haghdoost <haghdoost@uber.com>
Reply-To: haghdoost@uber.com
Content-Transfer-Encoding: 7bit

From: Alireza Haghdoost <haghdoost@uber.com>

Prevent arm64 frame pointer callchains from exceeding max_stack when
the missing leaf caller is injected.

thread__resolve_callchain_sample() caps sampled callchain IPs using
nr_entries < max_stack, counting non-context IPs (ip <
PERF_CONTEXT_MAX). On arm64, perf record --call-graph fp records
PERF_REG_ARM64_LR, and thread__resolve_callchain_sample() injects the
missing leaf caller via get_leaf_frame_caller() and add_callchain_ip()
without counting it or checking max_stack.

If leaf_frame_caller is injected before nr_entries reaches max_stack,
for example when a sample has at least max_stack raw IPs or injection
occurs at the max_stack-th slot, perf script --no-inline --max-stack N
can emit N + 1 frames.

Count leaf_frame_caller and break when nr_entries >= max_stack. Defer
counting chain->ips[j] until after it is added. Since leaf_frame_caller
always precedes chain->ips[j] in both ORDER_CALLEE and ORDER_CALLER,
this caps sampled callchain IPs at max_stack in both modes without
dropping leaf_frame_caller at the boundary.

Fixes: 32bfa5bf71db ("perf machine: Add a mechanism to inject stack frames")
Signed-off-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/machine.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 15e1aec9fc6c..a72701d3f572 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -3019,9 +3019,8 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 			continue;
 #endif
 		ip = chain->ips[j];
-		if (ip < PERF_CONTEXT_MAX)
-                       ++nr_entries;
-		else if (callchain_param.order != ORDER_CALLEE) {
+		if (ip >= PERF_CONTEXT_MAX &&
+		    callchain_param.order != ORDER_CALLEE) {
 			err = find_prev_cpumode(chain, thread, cursor, parent,
 						root_al, &cpumode, j, symbols);
 			if (err)
@@ -3054,6 +3053,8 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 						false, NULL, NULL, 0, symbols);
 				if (err)
 					return (err < 0) ? err : 0;
+				if (++nr_entries >= max_stack)
+					break;
 			}
 		}
 
@@ -3063,6 +3064,9 @@ static int thread__resolve_callchain_sample(struct thread *thread,
 
 		if (err)
 			return (err < 0) ? err : 0;
+
+		if (ip < PERF_CONTEXT_MAX)
+			++nr_entries;
 	}
 
 	return 0;

---
base-commit: 05ea09167e4e455edafe3bb7d8e2d09e820675bb
change-id: 20261218-perf-arm64-max-stack-2c8e37e93495

Best regards,
--  
Alireza Haghdoost <haghdoost@uber.com>


