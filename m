Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549435;
	b=LlLumY09H0e/1u3yAgBtw5Mv/TefLjrvWG8pIKnBP+XYCVARn4xh3DWy7UE5VbXSYyAI
	 qRkdjiN7DXl+n94V7EKPKSnCyTpq6v/LFAVRGFrMEgCuSvStoVNJZX4Qkd3OjjoYhZBYI
	 LWBPeeU1hpo2XcXYqC0sJLGwEPmY1q1lsJxG6JPHTzTrMSHH/nYO2hsjWv/O9B/7I5txi
	 KaC5vxcaOieRq6Usbs3EgSCoGXjbDHRPWBTpJ4DWe1d1TO6LICdgwfZ40JlVG+8mSXeif
	 wvfS6c9Zi/OEfyYCxDycoz4mAiT3esRTaVPYCmP4C1SfBOp5WRPziVS7lr8vDg0Nhww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UVeYcrNluvevK13idZ2PFEsPeDi0MHB3kAgaGNkDFxI=;
	b=dDVe21VMigjDeXdFbjYiJo69mQk/YhcXewVG0jzquXoMiK945W+8x1tQC97PFDokfecC
	 fO9rsTnDLPLry1JR8Vb9C/DHPfyH7SQ3sHLkShdJhpw7D2BOzbXenhaacRXbzUa+1tAeY
	 XympmU5kud/yHmU3yJtLgGptNUL89xxslxNLb4zx7Zd/TVH4l+c8qDwpIl3FuMj07jMMQ
	 j+Ds3P54os8Al9Xml9XeOjqpDJ7olfB7wap17EbL8y0DOCphXePQa3Su2J+FYp6hVJD+J
	 DvK4vOvN8hbQUnpjFgr+ArfC2ZVG1iJylLNHIxunNEFOt/hWaYmc6RWDjAIHQSXQe+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDfKA7Wd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED76606A6B3;
	Thu, 17 Dec 2026 23:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDfKA7Wd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6F8D1F00AED;
	Thu, 17 Dec 2026 23:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549435;
	bh=UVeYcrNluvevK13idZ2PFEsPeDi0MHB3kAgaGNkDFxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aDfKA7Wdm36d8B85U1GaP68nHVG4bTa6qP5OUTsF/7Ubr0Ee4+h6ZSd+afKl9T9Jr
	 O4Eut+h+96RsZd5hLM4njn7ybli7h4B1Onqy/JDDM7doSxxIJi6rUyZOvqgO8t41+C
	 zlMuVpDEcyoRRBldLZLbx4ZRvob1GxfDykVSBkKO3Ep5xHPD3aWo0gEJIRSosAKmV5
	 ca+uePUktjiSCf0+sDDCEudLzh8TJLIJz3/r3btdBmZsI//aWB/ohEcAB54aeIrt3c
	 83/VySom+tXJ9zr9MT+GeYIG1KX4lwK5W543Y+Y/NGMqcM/dACo7GYhrOmIQoSzj//
	 KTR1hEPTTYKMA==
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
Subject: [PATCH v8 11/19] perf test: Add struct dsos to lazy symbol fixture
Date: Thu, 17 Dec 2026 15:16:55 -0800
Message-ID: <20261217231703.1736290-12-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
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

The lazy symbol tests create a standalone DSO via dso__new() without
adding it to a struct dsos list.  Once lazy symbol name loading uses
the DSO data cache, dso__list_add() hits assert(dso__dsos(dso)).

Add a struct dsos member to struct lazy_fixture so the test DSO is
owned by a dsos list, matching tests/dso-data.c and keeping the
assert(dso__dsos(dso)) invariant in dso__list_add().

Suggested-by: Ian Rogers <irogers@google.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/symbol-lazy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-lazy.c
index 0e182838948b98e9..cfedfaf8f41b604c 100644
--- a/tools/perf/tests/symbol-lazy.c
+++ b/tools/perf/tests/symbol-lazy.c
@@ -15,6 +15,7 @@
 
 #include "debug.h"
 #include "dso.h"
+#include "dsos.h"
 #include "env.h"
 #include "machine.h"
 #include "map.h"
@@ -69,6 +70,7 @@ static int test__symbol_lazy_choice(struct test_suite *test __maybe_unused,
 
 struct lazy_fixture {
 	char path[PATH_MAX];
+	struct dsos dsos;
 	struct dso *dso;
 	char **names;
 	size_t nr;
@@ -79,6 +81,7 @@ static void lazy_fixture__exit(struct lazy_fixture *f)
 	size_t i;
 
 	dso__put(f->dso);
+	dsos__exit(&f->dsos);
 	for (i = 0; f->names && i < f->nr; i++)
 		free(f->names[i]);
 	free(f->names);
@@ -111,10 +114,13 @@ static int lazy_fixture__init_opts(struct lazy_fixture *f, const size_t *len,
 	}
 	fputc('\0', fp);
 
+	dsos__init(&f->dsos);
 	f->names = calloc(nr, sizeof(*f->names));
 	f->dso = dso__new(f->path);
 	if (!f->names || !f->dso)
 		goto out_close;
+	if (dsos__add(&f->dsos, f->dso))
+		goto out_close;
 	f->nr = nr;
 	dso__set_symtab_type(f->dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

