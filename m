Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455044;
	b=JFsbLAwTmHuvZeonQBnc0eO3WVGK+t9T3uKVaSxU+VK+ygF5KC7TH5+3pETRoWVQkih1
	 ybIEHIvk5UsxDiOr/SDw85zJK2WmO5Eev16W9/BRQSBAgH3KtSs5YHaVgw9YpKa9dcnIW
	 XMmo1QT8rNXFqswOqJ/zNCmFVUQ7cXGtqQwijwpXx1J7hPgVV7SrMm8TR0SIzPqgEt69Z
	 wtGqG8q/FPCaj6002gJ8CkMZm1ziCMTQZPCc325pBtxiWq7TKHcz3a+YnJr102hKdSeiH
	 32VNEEpeqrW73/MWNxiLg0keqCPzN7KNIfzAPdADAJ4s/9oLtvwd7ixO8EoJGZE7Gag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uOFzeuiV7oGeEUx69mGHKWjatOg4BXW8kYZeMBUDBYo=;
	b=XEam+udPqPbbsgTfw5flHbsfq0tJQ9xbqlFAi61DTFftORV9HB3UjdLO+jOY0RCL2i9W
	 +8T19F5RvNqBoXZKiW0KG/oiQ1yyE0drhu7UviD6nQSJ559yEju0quk68kBLihwSE85gJ
	 AUVh6eUKezJrHvctFRVuSASQYBzANzcdOqReJbKeKhpy/vYD82lXN4x+HFO++Pkjp34DG
	 yS5hFCr1/ce0aQql7fYijq4nGuSgCM0lk0ImDA2dHBwx0xGNcjxaHpRB2y1xfMLkfpxOB
	 /3/SheWyum5zPkT3qr5TuObH6DRsr3QAwNMLY6bspGJ0NHHF7x4+0h7JExDNMrD3nVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzExwIuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65FD60A262C;
	Wed, 16 Dec 2026 21:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzExwIuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF8F1F00936;
	Wed, 16 Dec 2026 21:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455044;
	bh=uOFzeuiV7oGeEUx69mGHKWjatOg4BXW8kYZeMBUDBYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzExwIuD8ea5aojouyGg6eWP9I1rTSii3G8USWv2g2ZklTn3X8Wp76vdXg9OllGyG
	 hWbr1DTzIWdgd3rGZHbALQCldynT8G05yfHwe75h2phinTJaFCboPHdMCD3WfZBesV
	 cNmfvgztwCo5bG/KiU2YHsUNjURzrJoV+iwaK0bjvZBHgjm9GbILVw33Ftay9WaYve
	 l3Ojzd9aAa1G2aWEhS13QRP4ldWcg4L1HnM1Uc0Ip92JxTga2GncuLe+oHxNt3ZxY0
	 61j/XU3eJ7dChd+RrjPqROgnmpqgmylss0aj0zxrca1v4VyIbQwdwq8k8GWxdyGrbf
	 F8TNYQ4AtsmaQ==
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
Subject: [PATCH v7 08/29] perf dso: Add dso__data_set_file_size() helper
Date: Wed, 16 Dec 2026 13:03:36 -0800
Message-ID: <20261216210357.1287996-9-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216210357.1287996-1-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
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

