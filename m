Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649379;
	b=r1di0xPaAUpQzLs/rQR9u9TnfRLflpIcjULTYXuhw261vpuy0pRnsqz4KBHs13qrVNmD
	 PkQ/uHNWa7LCZl/7r22UhPfd9r8An7xlLPvm5clJFDlPYqxLfOu5ANIRcn5o+FHrDiT7r
	 NXCYTuC2sHp3UEFTDav00z6gfBWCyhYIKY/vIyCVsbnnrJJyYq0VHrxj7j2i3yC21bVjF
	 1XHjxy8Dt5Jir9N6GPkku5wgJTiLQUiV7bb7qDMsYIyhgdNWf8WlROHq7FDIoqLEziPhc
	 ebq87RDL5IC4iA9/wEXnjW4HFKo36qJe6lOasEXoiVbdOBdOXqMED7bEEwNv1hcvZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
	b=r4EGdznAbMUq1qQjWhZ7UK1YuX8VIgMOoxlTjEUOrbjb9qxMTHfkMaAj15urVLOkYPYM
	 EyP3MSTrF6xsf/vmxRzt9Lu9E945qufV5++9LP4OjEeYr1PhDB9HqgqM2U4E/bA1Im3UH
	 IH419Zr4C0k5Xfcv7ow1MFSnrDsvdku9eZrcV9t5BW30A0//smUkV8WUGNOAhGRTOVccS
	 Y2zOk53vFcLBJkE0gLyA9srMsUVLD1zfSHX1Il+LvJ+AnlFhUpFHCIlWfxKi+Sy4ahuD/
	 Vw+tBOq9RtAmj61oNJIX3xb6dRcpTpJxW1ccgsPxnJUvK9oii5dBf7ZpZZxy5ZJlzNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdwrOxVF;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A37606A692
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A37606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdwrOxVF
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b76a7ecf59so26570547b3.2
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 19:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649378; x=1798254178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=ZdwrOxVFuMqmdrXUe3zI89g8R/c9j/ByQmOJhgM8eNWCJfQ6h78STQ3TuknDizxEZF
         53tcDtgxKI0OZMZ0kYxmO+goEW1IWUPBI/Rz65/oopLgE8yQ3N7gFYOCF4eBQmkvXcSv
         7N5r4BGRTHL+nyFtn+fxhFw9KzFVoQ6NRJrgUGWBQDTWHyKZ99nGlZEB51mR5zj02FgK
         dHqVkZHXGlb40GCAPpVCDsDyH7lZ6C8ijJYAE9oTJul0vSwk4zXey+ygQJJA3GVLckHT
         hfPb4xKShwt7pOvSmuXwVfzkzOeC++Yfk1KJOblxH8zg93lxa+uYhwF5gU6Yz34UE9+F
         4g2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649378; x=1798254178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wsbv1T7SXbJJM5uyJa8/FTSkw8eF6pOss+BwlsxktHc=;
        b=Eko9mzqthBO3kD3WhJF6HPNSFGthZh6T1NTJdkWsPP9FJfb3NQZ9J+KiRS1JbeOtrJ
         EjR8HTIuMbkpVfNoFDEOLmttqKAyy8CX27bOymCHD3ZFRvOkXu/wl1HA6L5Wt8NXQNSb
         Yj6gX0U/g+Wp0m/ZH79O9EpJGeuJCaTwgGnPkGVO2UKO7AmcVIZpoFosfeWisUU7MVxG
         iOPdG7FAelvovc0NknAPDWkH0A3GaI6CK1TAesA5fbbEtu5u6BzBoU0AYcrSbRHLtToA
         eJQx6IJS1j3KbZji1yreHuEzUz4gFZezbeCsVRL8i9I5q5AiZIbFUTQjp9/PjYN2BMJe
         5rew==
X-Forwarded-Encrypted: i=1; AL+hErHF2hwhQoiayVGDEzV+x0XulN6pu8vs+L8p/YaeNUq5t2lsqb43qh/FLQu9wAPTIfShM0n0RBzpclzxuJV0Dtom@vger.kernel.org
X-Gm-Message-State: AB4q+uEkgT8rX6+r5Dp77ZKWWoVRN1i11f9toci2EueMtVPy5WfCl/SE
	3Fu6ol//HBFVBcOfYPsTLvyk0UxUuh5mAlFlGEk1c0BDyEKus520i/yz
X-Gm-Gg: AZFdTZfQHWDC3C5ozkLxDuhbP4FLJ3fW/8VkCIylg58mkxE1Ja4VTsWky7iz02RNqaa
	Pli+02qRbIaqXfiIcEjQ0xN1FCASsU1LAgdpHa9SQ/rBHkU4U+vae+FqZPi+CDTnkwt1ARejVnH
	RqFIk5h+MlCehFigSR29HGP/VjT+6Z2rGuYz+UYRbpaeEHeixIMni+jNxZOEAg9B+ZGgnWu182L
	2IlyZoR6nyRnRr7XQUPDBhtMMIAdfgUN4Ktxe1qyNuiawBCgW6gVvMDt6zNTOqPExFHb7rwBVfo
	/FEo/LRIGR7ly6/gJkNla0qaUMz8+yAsdJ6t7Gl8geIGWkkXlN0M/AGwsQGj96aLNHsBgK//AKd
	2sOwsHuyGcyze8wBEOXYZXR7bKGB+MZGE5MAt5f0ld03OoPQt7KxBulWBmE7tQ0Tt1VYuIwIOOr
	9HHM0YWvYAgCLp7r3AoKMV9SVFmapklhks8/ugQnFEHapCjZfWfPTt+NTCQWOr7q9ajPgPOhapP
	9ootMDbYS7CfcLtIX1MF835LlV0YdWutAGQ+e0Ltn72fckOQaZHdOng23x8B9y6/8L7WYUSyh2G
	/LLcnSXwYf/JiWjUOSAj+1fVYCtjQaW25A+meVTNkPltc72QTCTAm25ca0UsCuAvOOaszUhXf5I
	p9uY8smEhMtSUkTYl0lyJhQC3BWO3DhMtrL1+jy5KD2bVhjLPI5vpgYw1Z2SO0WORp/X076HxkR
	ULffy9xcAqag==
X-Received: by 2002:a05:690e:47cb:10b0:67e:58f:5736 with SMTP id 956f58d0204a3-681da78ac29mr38169d50.77.1797649378088;
        Fri, 18 Dec 2026 19:02:58 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:02:57 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v4 2/4] perf python: Add clockid attribute to session
Date: Sat, 19 Dec 2026 03:02:48 +0000
Message-ID: <20261219030250.741496-3-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219030250.741496-1-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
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

With perf record -k/--clockid, sample times come from the given clock
instead of the perf clock, and the clock is saved in the perf.data
header. perf.session doesn't expose it, so a script can't tell which
clock its timestamps are in.

Add a "clockid" attribute with the clockid_t from the header, or None
if the default perf clock was used.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index a206501c85d2..0fefeeb9a46e 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -501,6 +501,7 @@ class session:
         ...
     e_machine: int
     is_64_bit: bool
+    clockid: Optional[int]
     def process_events(self) -> None:
         """Process all events in the session."""
         ...
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index b37f10a6d894..4807a05661ae 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -5321,6 +5321,14 @@ static PyObject *pyrf_session__getattro(struct pyrf_session *psession, PyObject
 			return PyBool_FromLong(sizeof(void *) == 8);
 		}
 	}
+	if (!strcmp(name_str, "clockid")) {
+		/* The clockid_t of perf record -k, None for the perf clock. */
+		struct perf_env *env = perf_session__env(psession->session);
+
+		if (!env->clock.enabled)
+			Py_RETURN_NONE;
+		return PyLong_FromLong(env->clock.clockid);
+	}
 	return PyObject_GenericGetAttr((PyObject *) psession, attr_name);
 }
 
-- 
2.56.1

