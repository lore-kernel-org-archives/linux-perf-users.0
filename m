Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597255;
	b=D2FNAmthtwkD3V3KTkVZkofeL7DhuYRErOP94bTEGJBzYhE4X+qkSzo/7temFAu8SSAA
	 Cdo6sENwLPmzHjcEMpeTuorrrN/xTRdClQFsL+HGE6hdKoKX/vh91inDn7nzDPdi04Cly
	 7nUBTlIcbO/bNdXQDv7RTsu5AURpgL/yrm6Qt21GswMvxQc9aCB44ZW28q7tMP9srEvCA
	 pli6gJaE9Wmkp0P6ntQpCIFro/Qt76YMqvIlwHtlbHR8sUQ8JSvRZNHKXyh1xG0CmC9bR
	 8BLqNnWufNrE2mTg7qPdZtC5NLU36fPQSkzyMNVMYeLEDNloohkz0HB1sFahMr07YBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7meEpH9S7gF+K5iPTtOuwGcwdhf3KSuEXkCDpPOaqNE=;
	b=DvGdikGodUQB2XkZVaZQ096ElH5hWtvPj4gslQZJJnybtReSMp4bTcPMhyoKyL5zSk5/
	 BhzqF8qG7VNKEYBX+024IQKTBiTsWrden7De1BFBtAPWm6Q83AGxS1cEMse8LMCC//WGt
	 XCbSklLRsKRQcJ6W/cHzxXrjzh642mcqaOhQWqc9n1tPy+7rZjnmrH17PxFHj5uTnPLvK
	 +DOI0PLWiaw2X4f1Zsf7LnwVATcIro5Iau/Y/tnN2OqmqlNdv6hO5CDcKyrjzYq1gL6kB
	 TD+16X2bn5v7J2HQFc8f/LxCxbIL5W06J2o450PGTQ3n6C9TkDtsccZGtXGQcRmmhtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgBGkznk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81958606A6A3;
	Sun,  6 Dec 2026 22:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgBGkznk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 077591F00A1D;
	Sun,  6 Dec 2026 22:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597255;
	bh=7meEpH9S7gF+K5iPTtOuwGcwdhf3KSuEXkCDpPOaqNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kgBGkznktGzYkvN2TSUmg8JsfPCbivpAsLbYVQI78Oznx9iwcMN3n0ZV1eXf3ZAn7
	 tOwCDGb9LT/mwxth6MhI9KwnoVKCynyv33Macfjq3Trw1fDD2TDY9H+oYJ1IwyIdA3
	 lvPC31MEKUfP9RJzqULD6kLQZm612DW54hc+POokWEomqke63Bv5Lqj31PZyy55t+a
	 lzR+nHxMxQKYs4gWLi1NHkmZo/oieoRaU9VlgMKJN+pyZzMKbpPpJpR+O909zmyfEk
	 1APqTr6nxFYKBg8hlodE1K6p2n2BnD+H+y+8DKVdfuS0+L97FS9fwjL6KX3GK9FDaS
	 NnkxKmzAH6gHA==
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
Subject: [PATCH v1 05/21] perf dso: Add dso__data_set_file_size() helper
Date: Sun,  6 Dec 2026 14:47:15 -0800
Message-ID: <20261206224731.3306351-6-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Add dso__data_set_file_size() helper and use it in
machine__process_ksymbol_register() instead of modifying
dso__data(dso)->file_size directly.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c     | 6 ++++++
 tools/perf/util/dso.h     | 1 +
 tools/perf/util/machine.c | 3 ++-
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 102cd3456ed8815a..397455f610441f9f 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1371,6 +1371,12 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
 	return file_size(dso, machine);
 }
 
+void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type __maybe_unused,
+			     u64 size)
+{
+	dso__data(dso)->file_size = size;
+}
+
 /**
  * dso__data_size - Return dso data size
  * @dso: dso object
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index ee39406a733d363f..051c1d418b45129c 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -942,6 +942,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
 void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
 void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
 
+void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
 off_t dso__data_size(struct dso *dso, struct machine *machine);
 ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
 			      u64 offset, u8 *data, ssize_t size);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 2750d507aecc29d0..969f7f64f37d9b61 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -799,7 +799,8 @@ static int machine__process_ksymbol_register(struct machine *machine,
 		}
 		if (event->ksymbol.ksym_type == PERF_RECORD_KSYMBOL_TYPE_OOL) {
 			dso__set_binary_type(dso, DSO_BINARY_TYPE__OOL);
-			dso__data(dso)->file_size = event->ksymbol.len;
+			dso__data_set_file_size(dso, DSO_BINARY_TYPE__OOL,
+						event->ksymbol.len);
 			dso__set_loaded(dso);
 		} else if (event->ksymbol.ksym_type == PERF_RECORD_KSYMBOL_TYPE_BPF &&
 			   is_bpf_image(event->ksymbol.name)) {
-- 
2.56.1.987.g2ec0ab4260-goog

