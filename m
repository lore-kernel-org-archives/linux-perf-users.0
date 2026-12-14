Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206677;
	b=nEZr28wgmoK1VTAZODd++CpyKKv1n3RQh3Qw0HfTLSDsVNFJOG17X4xWRho+kO20qsXs
	 eN8ww57oFYf8YjYC36UAgOXerGNtxSZQDVUxuQ6+/lW0diZzbDlxsPCWs7gJkt9ieiOVA
	 vKuh6iyWd0Hicgns2iANZvJv0yGi50qCaz48twgpIengjNKphz1DNHb4FruyknSQYxSr4
	 4B32Y6sHsxJf6m480elOnJrxvIHcRF42LIu/aOIH0jdnicBH6WF2EvGRNnaBdD0aGh+yE
	 4JiOuJVr4XIz1SuUf9F2P42+wXpSufJwrdLivmx2CXBHDtivw1YsOUl9nUFXpQLa7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LR3h7duaI6+L5wZ8RV0BAZUCoUvYmc/dTjDiQdD7rYw=;
	b=IH2Wqt2yp2Npl6y6PRLJ/KeWwYeDdq9QtNHLzWnE7coQFyUF36V3/G/DJmGqd44nEsLG
	 e5xAEdt/E3Mklii/kcMGOALCSPVnDQdwPDJ81NuU6BDU7PQefeeYRE7b+viWa8MgrSdcW
	 mRVxx0yBuzoooJIsL1+f4/CxtlxYSk6XIoHalrNwDbKNCjeGl1ASKuAjYTEqDJDtVkcj6
	 xm5NJ7bg7iX6nr9GcdKaTfkR0Lm9DoGS7gfZQgdC4WMF+124iIsmMhiV5sCb72BansPqP
	 erjSp9B0554EhrkIbzHQRXBRZCHRU+TOZ3jbCmkLThMXhpV/BzKoNdnC3SYrvNOKhgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDF7Wo2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD78606A68C;
	Mon, 14 Dec 2026 00:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDF7Wo2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A36C1F01569;
	Mon, 14 Dec 2026 00:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206677;
	bh=LR3h7duaI6+L5wZ8RV0BAZUCoUvYmc/dTjDiQdD7rYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDF7Wo2H4MOQgVuj/KxSKdLPCSItBafprdTt2nQp08Wzoq7zh+kh4yKJDM3GhInf8
	 tmChhj0aOEXKJEsjRE3xOe3pj4GrIei+YyWG8SkPQp1qTYhA+478BJfxyQy2vYGOLf
	 AROTFLFVVs7MDepI6OAjZePuv0ScKBUQPiTiEQJCa5i9z9KfTOD9SkUMtNf4OTB4zp
	 P74QaNMn/UCTm/YvQ1Z8GENX4ta9ANtVbKlwhFvgyY1Yge19Pm098Bh2H2DiZED7no
	 0rnQHSINp1CgsyLTfGpgC3AhaN6zqsw2b1zzd2RbCQKnjAcQahUUzL6gpb3KuWXmtg
	 45+HsIzRTLCnQ==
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
Subject: [PATCH v4 08/26] perf dso: Add dso__data_set_file_size() helper
Date: Sun, 13 Dec 2026 16:04:02 -0800
Message-ID: <20261214000421.407395-9-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261214000421.407395-1-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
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

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/dso.c     | 6 ++++++
 tools/perf/util/dso.h     | 1 +
 tools/perf/util/machine.c | 3 ++-
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 11049a607830e35d..2273627775193ed0 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1385,6 +1385,12 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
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
index 82bc2955b42288ef..d6feeedb2df59d11 100644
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

