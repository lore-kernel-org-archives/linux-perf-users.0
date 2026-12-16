Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443507;
	b=bxyjp2kU+XPe5nMnBbzRfqyLP/KLWtWDPORC7nQHGmTITF2Ut1s+2kx253JOCMx4fFJk
	 FoXMi9mYN8JdvRhVDlXkY3DDt5maavJf40OZXc3B9onkQX3e0KWYCcIH3yxUx8a9NjGWX
	 UXox0D41PwZqx1p3Ei+ywLCzhcW4L+qZUhgVIe/ReZ4DcvUmmL/oD0XiV+OcEMvYMw+LH
	 JxRP0I6Ev6Zu8KD1/xBx0TDWWuXeCN6+Q49S2SVY0tqirm6J0QyPkpckv3BH2QgNCfLk1
	 HX4S6U5lhb3YApgjnCMdZle9nzmPeUACHyqLl9MAqf1bwlMCs5/LzUgHBFgT2pjgyHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uOFzeuiV7oGeEUx69mGHKWjatOg4BXW8kYZeMBUDBYo=;
	b=vU4QxJIrSbntVwQAEttOYvYVblTtWIEc8wRYAcf+19gw4LtZxtNOiccYl1ZKQveGTIIB
	 zcq4kp4pe18I+swOAwSiE+Eh85qvIytP9u1eyOa9XwRyh9BTPVFkEBMxeZKCVLi41no41
	 lDUE/02vXacSabnKHmDh86QNqiSkmXI/6VQsusO24KP51CT0G03NVD1zsl4blST8DIWp/
	 Dre18uFvf6xb2oHijDWXM2+eqUm0h7wCiXHTFcu/TofSYOLDmPd/+Ca5PtAC72pEWyXCx
	 g0+UWC6mEio10RT9xogQ4ujdG0qZwVHb6BLLc5RHh3cBe1xQfECgrkmb74GHbkF+aKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iP6Oy7ks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5D5606A6B4;
	Wed, 16 Dec 2026 17:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iP6Oy7ks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA481F0156C;
	Wed, 16 Dec 2026 17:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443507;
	bh=uOFzeuiV7oGeEUx69mGHKWjatOg4BXW8kYZeMBUDBYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iP6Oy7ksGfXAW2egPQzsADkSk3jClg1UhMjAe9WATDNXkTXwnFMwLQ2mm85mWe3gF
	 OxZL96h5CpqzCNVXlGrOSe5mnMWIEvFh1DFnLrzpmQItMSm/Vz5SxkhkZd9iGmXLGp
	 a4w6H8LKz18x1FVKCugpygOQr9Ydy/iFqP8eqsqX4NdDpcmn3zecGPiqxTOEUjWjF9
	 oS5Xg+yTtXGL6+waoO3YR0QS8yz+E+1jthvitz/0uD8x7Wd7dARCx0kMN+GEMBGrNu
	 LEqdDYpBPDDWjj5VHrfwD5prGuYzuwmypDkNCLcAteSaSiMH78c/u1bHf0p4fN0b4H
	 1ITcXE8jgDwMA==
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
Subject: [PATCH v6 08/29] perf dso: Add dso__data_set_file_size() helper
Date: Wed, 16 Dec 2026 09:51:19 -0800
Message-ID: <20261216175141.1175133-9-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216175141.1175133-1-namhyung@kernel.org>
References: <20261216175141.1175133-1-namhyung@kernel.org>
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
index fff37668bcbc97a2..16296222f0079b91 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1387,6 +1387,12 @@ static int dso__data_file_size(struct dso *dso, struct machine *machine)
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

