Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407104;
	b=F6C407VjWhmjGyd4SC9ryY8WwUQVIBRLSFfXVzgpHy20F7dAfZWZq5kI4GMZhHOhnz2s
	 d2dIsfy5a14MZSrUq2GNvVnqBLE8Q4GTMjZBL9ePEM9JqbnUTkPnHd7r8VO4fdXEjsAlX
	 CjlO3Wli3exjGioyw9CLjncxZdzUL4mDSt8z18fqwKsEpeprayrX2vOtUiUBQCRSq5uFS
	 ImbPWUyaT71z2xd4Vw2majcYnid+n+uep3yaxqzNHZhEJ1D2THLFrck7R9GE634Z5FAF+
	 KLt0Np4vibHmniHkhc+TtCDtbYL0vuqNR6Z0xaDR0O7hIz9LIJen0CfOeRXTWKrEzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RhZYWFegk4KO51hcCC1TlCMpD4QjOJ3BvU/1kbgRAko=;
	b=CD54VsYZR3q9jvYT78P4Rmop1rj89jcCfVBwMk94Pzmp5R4c6cbFmTkGpzoNqB3N4REf
	 i4vPi7xGSiugJNeYNYZXkApL32n0LByimdSgzKVqAzTYMuTIhCBfiRDlAkR5mGXAK0xTC
	 UcbV14QSDoQOoqg3YP2QqIZNWRwvB2dbI+KxpENmdl0yJtV1bRKi1kwwmv5P92fAI5Dol
	 FNYaZbWovgnSjCCanp91BoRtlmUjg/Z/QPRsdtqnKWUhQ3gx9OkacuU4d6Fsfwp0e6QrV
	 WPKm9SJQM0kUySSSM0uhoRKDeqb6Aoexayn8nUBwUczvRJ0yixJLm2ve0v/C/n+O6Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L5+Hun2x;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7EA606A331
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7EA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L5+Hun2x
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2042732eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407103; x=1798011903; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RhZYWFegk4KO51hcCC1TlCMpD4QjOJ3BvU/1kbgRAko=;
        b=L5+Hun2xFFEH58Pm6IJfltuQ5MHvZUmrd4pM17nDWCWrhvetmE6xt5ZvxKe+AE2iIg
         KEmWMLVVrOh5PCoxFT2YfAKkzNvXb06ksvdP0kENGfOsaK9XyAmarozYMJ+z067Glb/r
         BrlQdID+C7PhM6YLigby6XNFwMrPJc5PzFXic1v3/qkvBF9PqCaBoQOSr5+57TPLbJTS
         zvBln3O7qrVswzI7EGMQPtPn8DYdXlUqowEMYfMFuZRujY7Xf7D7uuy4pI8feTSJPiLz
         dOtTe8ittRvbrirL684Dl7CfbJ9NitOjHuIfqAt747BtYEljr+xUCUWY4xFyL/xztLmc
         icIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407103; x=1798011903;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RhZYWFegk4KO51hcCC1TlCMpD4QjOJ3BvU/1kbgRAko=;
        b=Q8nLP4JiQmh+ERDzS30FsesE7vlhp0geRtk8pMB5pLJYUtno0ali6MDq9p5CfzRMU0
         vlhAP+9WmHiBf13guW28yySQGvjqvTFaD0GrJfQyxS9eHiulxtxihrbdf6yHvr8nm/84
         22k49uRCUqzKFE5PEeVuMR61h5jBTn2AHc5G1W3rlljZAyld6qAvulHsRMj1F0blZgpv
         DCfevBcyVNGHXCWovR3HEL1yLQCg+7G+QTh2SfnaX8laggFTEzobF0I8fEg6k9NfKkbD
         F8xXRzVHA60rvxR0MjBfDZEOIEbBpV3qX9Tp9YduKGDBSlRBB086QncDKsR+B654QDHf
         24Bg==
X-Forwarded-Encrypted: i=1; AL+hErHIV09ftQjEl98K27Z+x9WjG1PdQAG7QDdM16rGP3dnH8JAIR1xPpb78YW4EKeoNkT42RHyEUGUIyLtv6JqtRT3@vger.kernel.org
X-Gm-Message-State: AB4q+uHu+skM4w4tNYTHDHW8qBcj4hK7eOV8WszobLNj6vPpT1zirOAg
	GnbE8vx2UP0P+gO/5E3HPMJUMmt3EDer9hdEVg26PVn29to7JG11UpQJfOu3Y/dcFXL6V78KuOP
	I/IaPTsEGmw==
X-Received: from dycoi10.prod.google.com ([2002:a05:7301:da8a:b0:386:ad03:ac2c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6147:b0:383:1bfc:f1c0
 with SMTP id 5a478bee46e88-38a57809587mr1730325eec.32.1797407102603; Tue, 15
 Dec 2026 23:45:02 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:42 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-2-irogers@google.com>
Subject: [PATCH 01/16] perf cpumap: Add cpu_map__filter()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add cpu_map__filter() to construct a new perf_cpu_map containing only
the non-any CPUs from an existing map that match a caller-supplied
predicate callback. Return 0 (setting *out to NULL when no CPUs match)
or -ENOMEM on allocation failure.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/cpumap.c | 50 ++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/cpumap.h |  3 +++
 2 files changed, 53 insertions(+)

diff --git a/tools/perf/util/cpumap.c b/tools/perf/util/cpumap.c
index 23ebe9b97f8e..d9d7209fe888 100644
--- a/tools/perf/util/cpumap.c
+++ b/tools/perf/util/cpumap.c
@@ -5,8 +5,10 @@
 #include "event.h"
 #include <assert.h>
 #include <dirent.h>
+#include <errno.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <linux/bitmap.h>
 #include "asm/bug.h"
 
@@ -216,6 +218,54 @@ struct perf_cpu_map *perf_cpu_map__empty_new(int nr)
 	return cpus;
 }
 
+/**
+ * cpu_map__filter() - Filter a CPU map using a predicate callback.
+ * @cpus: Input CPU map to filter.
+ * @fn: Predicate callback invoked for each non-any CPU in @cpus; returns %true
+ *      to include the CPU in the resulting map.
+ * @data: Opaque context pointer passed through to @fn.
+ * @out: Output pointer receiving the newly allocated filtered CPU map, or %NULL
+ *       if no CPUs matched or @cpus is empty.
+ *
+ * Return: %0 on success, or %-ENOMEM on allocation failure.
+ */
+int cpu_map__filter(const struct perf_cpu_map *cpus,
+		    bool (*fn)(struct perf_cpu cpu, void *data),
+		    void *data, struct perf_cpu_map **out)
+{
+	struct perf_cpu *matched;
+	struct perf_cpu cpu;
+	unsigned int nr, idx, count = 0;
+
+	*out = NULL;
+	if (perf_cpu_map__is_empty(cpus))
+		return 0;
+
+	nr = perf_cpu_map__nr(cpus);
+	matched = malloc(nr * sizeof(*matched));
+	if (!matched)
+		return -ENOMEM;
+
+	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpus) {
+		if (fn(cpu, data))
+			matched[count++] = cpu;
+	}
+
+	if (count > 0) {
+		struct perf_cpu_map *res = perf_cpu_map__empty_new(count);
+
+		if (!res) {
+			free(matched);
+			return -ENOMEM;
+		}
+		memcpy(RC_CHK_ACCESS(res)->map, matched, count * sizeof(*matched));
+		*out = res;
+	}
+
+	free(matched);
+	return 0;
+}
+
 struct cpu_aggr_map *cpu_aggr_map__empty_new(int nr)
 {
 	struct cpu_aggr_map *cpus = malloc(sizeof(*cpus) + sizeof(struct aggr_cpu_id) * nr);
diff --git a/tools/perf/util/cpumap.h b/tools/perf/util/cpumap.h
index ee0f6139b04a..bf45d2927e63 100644
--- a/tools/perf/util/cpumap.h
+++ b/tools/perf/util/cpumap.h
@@ -50,6 +50,9 @@ struct perf_record_cpu_map_data;
 bool perf_record_cpu_map_data__test_bit(int i, const struct perf_record_cpu_map_data *data);
 
 struct perf_cpu_map *perf_cpu_map__empty_new(int nr);
+int cpu_map__filter(const struct perf_cpu_map *cpus,
+		    bool (*fn)(struct perf_cpu cpu, void *data),
+		    void *data, struct perf_cpu_map **out);
 
 struct perf_cpu_map *cpu_map__new_data(const struct perf_record_cpu_map_data *data);
 size_t cpu_map__snprint(struct perf_cpu_map *map, char *buf, size_t size);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

