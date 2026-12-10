Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888971;
	b=o8xQt+ehKaw6/+a3WjaPu18+jHMvokjtw1XtUSSD4udsWNi+0kqjtuMSO9JiPsPnAoVj
	 BNewwkvFYCZP/x76tNCqkGBTrd5uJ1xhyyW2DMsVOZCMeBKQodeJNpSHGRTriqr3vMSqb
	 Hd1P+Ob/G1BT6iBwaBbCb3czUefSL4n0us+qtIsKvrrTrZySfKOPFX0AH+B1uHPkMvVBn
	 2FTvTeW4PPMppfAYnqsGhSSJGou9viSdkO4HucHGTIGEKSvWSGMre5Sn31Ua2rnRq3nZ7
	 /EgyVvocAzniZrvagWiqerse3khNl+JJiQj6fq4Ls+fvcLjh3OXSiGntAuQIhR2HiwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PCJrbMJ2o0au0d6ns7wR1E8XZddix2ExL6pm1qHgB2k=;
	b=GLUTaWiGHKp46wromhNUSxai5imH/m0dlagcuZeXfq6ppXbc+4q0V9FUfcYRKu+2eNYE
	 0WUOAegqN9RVf/d5oSzoolx7lMaQjMARQdvyEn9AG1gFbmusM/h4nOJ985llnn6auM8uA
	 jUPg1O0tvdkrKXCGkL266gz0mGEV2r6zKLQUVcOj3kB4jYWagciJ/X2n62DFsGQpL4Tgl
	 joJizYk3iCr3ggIrKuyPGxfGVjPF1wy+emnbdG2XinYQI7+Y7H5XlOuCrF/XbJvBUeosR
	 J12wnVm2I1Xt5ofIBh9B8JY1zBZWlnt2I68Ati2tcvJ8t2hrSXRVelWs4Yk9PZTSihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8t1avPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FE4606A6B3;
	Thu, 10 Dec 2026 07:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8t1avPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AD71F00A11;
	Thu, 10 Dec 2026 07:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888971;
	bh=PCJrbMJ2o0au0d6ns7wR1E8XZddix2ExL6pm1qHgB2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M8t1avPqGOTPjj/dKFueQ2U+QjD4+GMKpARAZUvhCPTnxIkR70Fszyw2J32pL0xQY
	 z0B5D+Ag/4MtYb3FVORAwTAZ1wWx4A5NG+Z/VTuowNTT1EfzORhSLDRFS4XQj41De1
	 zhyroP0o6OKA5BqB89YaLijDNVelo29dE3fqi8tQXicBTNsEgPMr/ZMU2ZeSQmQUOS
	 qISBDHqWZhVoU0t9FlQfKfWnTZaZ/2lKM7w9/8XZs77344Wyn7bA5qMXrlQaKJGM1R
	 /nx09Q19Nr4/xiJZEkzVgqOF8Pyv78fa8/tFxo40nANlIrjhDVEmBN/n+SfBnDF+Kk
	 w7PvZOBEFVPAw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v2 05/26] perf dso: Add dso__data_status() helper
Date: Wed,  9 Dec 2026 23:49:05 -0800
Message-ID: <20261210074926.84472-6-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210074926.84472-1-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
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

Add dso__data_status() helper taking enum dso_binary_type and convert
callers from accessing dso__data(dso)->status directly, passing
dso__binary_type(dso) before map__load().  This prepares for supporting
per-binary-type data caches without prematurely latching bintype_searched
before symbol loading.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/builtin-script.c | 2 +-
 tools/perf/util/cs-etm.c    | 2 +-
 tools/perf/util/dso.c       | 6 ++++++
 tools/perf/util/dso.h       | 2 ++
 tools/perf/util/intel-pt.c  | 2 +-
 tools/perf/util/thread.c    | 4 +++-
 6 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132a7aa..0cb78630fe2e1d59 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -1220,7 +1220,7 @@ static int grab_bb(u8 *buffer, u64 start, u64 end,
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR) {
+	if (dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR) {
 		pr_debug("\tcannot resolve %" PRIx64 "-%" PRIx64 "\n", start, end);
 		goto out;
 	}
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a75b550f12677c40..ebe69e107777236b 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1197,7 +1197,7 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 	if (!dso)
 		goto out;
 
-	if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
+	if (dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR &&
 	    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE))
 		goto out;
 
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 8afd619d04dea4c1..106adc85cb63d512 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1052,6 +1052,12 @@ bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by)
 	return false;
 }
 
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type __maybe_unused)
+{
+	return dso__data(dso)->status;
+}
+
 #ifdef HAVE_LIBBPF_SUPPORT
 static ssize_t bpf_read(struct dso *dso, u64 offset, char *data)
 {
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index dcd4c5c6cc3e7ea1..16581d7f2368ccbd 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -964,6 +964,8 @@ ssize_t dso__data_read_addr(struct dso *dso, struct map *map,
 			    struct machine *machine, u64 addr,
 			    u8 *data, ssize_t size);
 bool dso__data_status_seen(struct dso *dso, enum dso_data_status_seen by);
+enum dso_data_status dso__data_status(struct dso *dso,
+				      enum dso_binary_type type);
 ssize_t dso__data_write_cache_offs(struct dso *dso, struct machine *machine,
 				   u64 offset, const u8 *data, ssize_t size);
 ssize_t dso__data_write_cache_addr(struct dso *dso, struct map *map,
diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
index 0543bb790b3801b9..95769d0fc8e5afb4 100644
--- a/tools/perf/util/intel-pt.c
+++ b/tools/perf/util/intel-pt.c
@@ -822,7 +822,7 @@ static int intel_pt_walk_next_insn(struct intel_pt_insn *intel_pt_insn,
 		}
 		dso = map__dso(al.map);
 
-		if (dso__data(dso)->status == DSO_DATA_STATUS_ERROR &&
+		if (dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR &&
 		    dso__data_status_seen(dso, DSO_DATA_STATUS_SEEN_ITRACE)) {
 			ret = -ENOENT;
 			goto out_ret;
diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index 8fa5fac9a8e7114f..59d16963510802d3 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -685,7 +685,9 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 
 	dso = map__dso(al.map);
 
-	if (!dso || dso__data(dso)->status == DSO_DATA_STATUS_ERROR || map__load(al.map) < 0) {
+	if (!dso ||
+	    dso__data_status(dso, dso__binary_type(dso)) == DSO_DATA_STATUS_ERROR ||
+	    map__load(al.map) < 0) {
 		addr_location__exit(&al);
 		return -1;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

