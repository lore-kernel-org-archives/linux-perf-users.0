Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400837;
	b=3eKATrz1DLZ/w60l7XiqTPKNcfM8ZEYVz5ymjXl0cgYgU/tIQYT4PKs3/FqrEFyQFbJt
	 VyGaSbTj+Q/5nQa+YWTTnXauv5TorrJtUfjQlcbyKFOg0Sk9/x00iSijSDivP5OpN/KaX
	 tX39tVnuFzTjJrtn2U5Ba2GCuUozr8j6c0zPPtsXrRsyPZ+OoUpimwIMPDY2hE6PlIJHd
	 VVdzZQTSIihHMo2ZenyGB2fhHtZt4os1vzV/PK4JwhknHwiuNsqMgfogYw4/3NieHI51J
	 gSyAdU4b5ODOMI56xhyFT52aqcO4w9Kl3Hr+k9DjOaMLQktn25vGqBK/PguFJjQ+NkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tqn21ICYA6Cuo+gnN/jVMPlWx6bVrZrpt6JcuCzXzPg=;
	b=CTlQW17PIN0fWxSE64exMy//3cMgfEbZKzIeA8dHrICpKvvEzCk0VII7RudFmZI2HQCA
	 3rApAZVAPbSnsAfEevn1lF8c1dCten3uc5Zn9hYKisigT3N6u/Z0qUyXqAvAeIiiPqnZl
	 Lsgg1G7hUvRHecKpX8JCGW8MhMb/vXVdcogsffavmUCjodf47/L3QhArGXzwKdD7ycTWX
	 sdf3DnFRe7tglzpOW45AxnF62zi1IUEx9HqIha+sb7DCBAVUaF0OmDWOEmTaMNPxDNk0K
	 NUAyiseN/hSR10XWOyCKx6scJLGI8CeNqpSTY01kzQacTZs5TSE+jqPjdxTv5Ly5N6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtIWmJ2I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39809606A6B8;
	Wed, 16 Dec 2026 06:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtIWmJ2I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76201F01569;
	Wed, 16 Dec 2026 06:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400837;
	bh=tqn21ICYA6Cuo+gnN/jVMPlWx6bVrZrpt6JcuCzXzPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TtIWmJ2IBi3le83uMSm5JJuugwnqQY+bhc2Pp6MnI1AnYW+ioOzly6bsTc9+/3Xon
	 AUA8sRYl67XzL9Z+Y/6jJGy/RjyoEPqAnm2yEsGXgKjX8ppzyg9p+iz+PTMDFmbH5a
	 TG0iwnTRyhF04XoUQK2vKjXGS9JAy6DDCoI/GKQ8o3LclMkEQdQIQfuUUqELmoPd3c
	 KweCbi6iSMZErBo7EVZY3vfxL7RUqjFwsEcgJ1Q2RDwf9L9hgKq0uuHtHkCv9W7AP6
	 5uH5rWF+JduZEx0Tqn6JMN2SE3ujDE84VVoDcymZ9il9jYY4XwfdHLnUzODXvJL3pt
	 SLqp3QlvLn3+w==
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
Subject: [PATCH v5 08/29] perf dso: Add dso__data_set_file_size() helper
Date: Tue, 15 Dec 2026 22:00:09 -0800
Message-ID: <20261216060030.1035826-9-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216060030.1035826-1-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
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
index 5fbc5941a2bcd4ea..3bcb8b34939d15ea 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

