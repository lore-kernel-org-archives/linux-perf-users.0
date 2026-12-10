Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888973;
	b=xbaaTyeHJH2TWxd1zMuhaP6luWRHXerKoqHdCJ556uBHsjz9Wtdh6bli9cWA2JcZKnSL
	 Vk0tfpoQVGIrxqAVJkufzdUb7OhiWlL57iz+Gf+hERdgFJoi42ZR5j/xRtuCPIYC/sndu
	 Mw1lHG/E5IrzA2+Ef17Mczn9MZrcpwzidFiloZTg4xtRiY0di1x6pfK2FRxX1dIxaJEQK
	 XPyQmNJ0UTDZhDb+KJndZh12xRzulk0mdR2eEAsyc4lcFUxef7OASluGvCgLhxX+ZFpfE
	 8tM/0KW0iwQkRMcQ3L6zZpMnakB7EejlTrBdky2wIY+uO+uVM15xjbSWTXsVQ5+Q5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xT9js9BHeLHeg7mgn42v14K/Dl807uNWensKjN5C90A=;
	b=y/6StNFggonKxzoaq5iPbEw1P+yXPlMs3cEevqK/vtqracM/hfI6zNc2LJaxomUr5/Wa
	 owDxLcGk04FzeyMI5jvI82r1NrOxa26h3uBoRHgfbjs8V2fczhiUEr8K+/Fop85heirvn
	 urUfFnKSJFgDjib+TRy6IZEy/+EsCVea8WT7rVCf4itVo+3GFm5XvJHoTwOTw+YcsR0Qm
	 bmGcMjTF2v+ftXEc9Ja/crLnKWtRA5PGftTWt/8KnrNDA+M+QMsmo5O9JrtGg5FIwG9+/
	 6j/FuD80tq4Jm1TfC3j2l7s++0MYi2Y/1L5XZWWjjSxRUSZS7I1sOeWZU8hOcLVTh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFNKUVO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C25A60A260B;
	Thu, 10 Dec 2026 07:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFNKUVO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADAEA1F00A2E;
	Thu, 10 Dec 2026 07:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888973;
	bh=xT9js9BHeLHeg7mgn42v14K/Dl807uNWensKjN5C90A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bFNKUVO+ZpGYF4PqiOXqJ7V0NPSN4KjgK4mKl0bKs3Hc1CuFDyFiEtCDx5J1SkQqo
	 D8GDFFsYWwb48wpk+NjUpBOjvRoDIxCd0j4bu/j0TwLHEJ1HVXiCu6dNk6nr7pJ/Dt
	 lpW8uwrWKCX02O40TK6cg6yO+3xm9P4A3myOul0Jm8Y5+b2CWUb51OimeqZnY6hCeJ
	 uGTX6r2zzDtrOTKGshoUMwhsadDdiXbe+xKWDmfLCECVIEUDFQagoyNYa9H8EhcCfN
	 HpAJ/6sguBKk4SqipWzF8YDiv8Cy0/pp8MrAzsObeFTxgEVDmK87FcK5fVh6ecoyd3
	 dyUe1lKLDl0Iw==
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
Subject: [PATCH v2 08/26] perf dso: Add dso__data_set_file_size() helper
Date: Wed,  9 Dec 2026 23:49:08 -0800
Message-ID: <20261210074926.84472-9-namhyung@kernel.org>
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

Add dso__data_set_file_size() helper taking enum dso_binary_type and
use it in machine__process_ksymbol_register() instead of modifying
dso__data(dso)->file_size directly.  This prepares for supporting
per-binary-type data caches.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
---
 tools/perf/util/dso.c     | 6 ++++++
 tools/perf/util/dso.h     | 1 +
 tools/perf/util/machine.c | 3 ++-
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 994b19f0639c4db5..cd9125a9b1cf444c 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1382,6 +1382,12 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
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
index 254e26627a2d3ad7..665a216a0826e1a1 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -944,6 +944,7 @@ bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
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

