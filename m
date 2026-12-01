Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127158;
	b=Bo8v/ICu+QS6nXDcKArJ+mcib04OIyePXUyTE5udCMvuOX3NSbOWZ9Ykg1WRYecJ5ZjK
	 YEXSqJQCEfAR6YpqSfOA+irxm4Gh1LetCE312QeAcDVgOxJ06bR+fhmQblokiOU+qe8ne
	 pmlzrXGStP1xgqdl33cDWWi1jbU6f7uYCtDh4dOjbIqKY6J/F90i/mhKSn/useSbBkJYi
	 PjwyociJ75VA5ATxLz6pr+wMsrkx9Ij7kw2cD0N9USgPaUUnoQsougxD6oCHDhn+260FY
	 RM7I+8yfMXn0+OD+Izzu6JFt3cfbPbpFDwLx39lyhKvgZo0TU0oNCCdEsQOqZn0xeOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8S+5+rTfXZt+lXMOWdGsNDIoPCYdh0s+74RzR0qZO84=;
	b=eBy9e0RFiNOvkqy+q7nluzlg9VyZgq5dt/ur89aJ6Y42ye8aIDnF5H/9QrXiNSmb4DSH
	 qDJY1ha1Hnws8arokG7qxj5Ny+W7ERYJdsIuf9CeoOnv6QCvaxZAh69AuSZezvUjavJHe
	 AfGykXFXBUylSq2TUjEyaczEfSKc5MVQjblz3iXUI91QybKXWdftLbl7nC/qEwvOx8N3U
	 y8X+EGI0jL3WT4hbY7mO00tIenORf9JjxEJ0LxotD62Lbs4fbwKRijMKDwChhB2pOnxo8
	 OkTq9P7KnL2FICZvbNFjm8s0panrczEFZ4ngJjRemdhHQV24I8289XJ8MrfMNA5y7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zm79Nxw1;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1493C606A336
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 12:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1493C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zm79Nxw1
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so72835145e9.2
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 04:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127155; x=1796731955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8S+5+rTfXZt+lXMOWdGsNDIoPCYdh0s+74RzR0qZO84=;
        b=Zm79Nxw1EnhuxSnZAjR3L2Xzk5TcA/te6PPdAyw3z4QIObjsHhlqD2wBLAFWUuBAix
         NVJ72SqxmxeZeurUqacUY3lqKzdQXHqcmNrGEF+LLB9gI2bceT4+7WUXkO1Ca5Mxc/SO
         ee0oFmih8MIqMsuXNEVfR3vfgYLWDVoniI49EkPGSj9SJv194zJ9LLDRJ6fo+HgagZfe
         7L0gEJiMb9JJdf3kuQJQg3Jq1i0x6GmBfBbXfJ6A+ZoQJQLG3nCqh48llUlvPu7DSG9S
         wtaqKIFVN2kqAYp/BRXd/MaS50ENvI1qbO+LaLmniNWuCaYS7UVLC7Ghap9crUWeXBVZ
         RYvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127155; x=1796731955;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8S+5+rTfXZt+lXMOWdGsNDIoPCYdh0s+74RzR0qZO84=;
        b=Tp9kgNrQlg54CMHsIBytQ9uU3QEColw4plroFHu5Lps9ZnY92IlJDTJ6LyL2hQPTve
         1VDCAUeroc//4A2FJjv/w+PR7ILTb6hYskodOnqID/QBjdxQn3vrWXoohMeNKJTV/c+D
         kKF9etyirWO0OcogV2lvoyhTBCAGKx/oZifG1kIfIMrlJja4gUpUwWc/MAgtsJhDR3u+
         XiECocjogq7vl0LTODKelovfYeoWxLfdwAqTVcCyM/WvVI1fCruocBucTpI/DmGScLer
         KPqbgtZMI0xsMH4yjFXJBPLvSi1yZLQOwstF0qXT5H2COXsn3/xNJrPxWEafSu76goFI
         DNXw==
X-Forwarded-Encrypted: i=1; AL+hErEqFPYUqv7Sy6ifhUQG75vKDICCA9+JI22bKHxlh9lZZRldigSlW31pnGhOsrLHW0coKjONqIeVTw8Ww4xjeSXI@vger.kernel.org
X-Gm-Message-State: APuU4Z+JVBWPiFWaGLdjsnVFgfoZwduOi6pymNZzoBy4tJ0BgOh/GQJr
	YsNwh87mmP6dbHETkgHYW0Q7WlWzWENOkxvsOpU1X7Hp7+5J5jhsAH9uTX6iHwBM5bmPOgb+IIT
	TLg==
X-Received: from wmil12.prod.google.com ([2002:a7b:c44c:0:b0:4a1:70b0:32e3])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a
 with SMTP id 5b1f17b1804b1-4bb88819940mr857885845e9.30.1796127155183; Tue, 01
 Dec 2026 04:12:35 -0800 (PST)
Date: Tue, 01 Dec 2026 13:11:51 +0100
In-Reply-To: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-perf-prot-mte-v1-2-4dc4e1da7460@google.com>
Subject: [PATCH 2/4] perf bench mem: Pass bench_params to bench_mmap()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Make the functions take a single argument so that subsequent changes can
add new parameters without more plumbing; no functional change intended.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 tools/perf/bench/mem-functions.c | 50 +++++++++++++++++++++++-------------=
----
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/tools/perf/bench/mem-functions.c b/tools/perf/bench/mem-functi=
ons.c
index 412281b03c75..92f41820137f 100644
--- a/tools/perf/bench/mem-functions.c
+++ b/tools/perf/bench/mem-functions.c
@@ -86,6 +86,7 @@ struct bench_params {
 	unsigned int	nr_loops;
 	unsigned int	page_shift;
 	unsigned int	seed;
+	bool		populate;
 };
=20
 struct bench_mem_info {
@@ -103,7 +104,7 @@ typedef void (*mem_fini_t)(struct bench_mem_info *, str=
uct bench_params *,
 			   void **, void **);
 typedef void *(*memcpy_t)(void *, const void *, size_t);
 typedef void *(*memset_t)(void *, int, size_t);
-typedef void (*mmap_op_t)(void *, size_t, unsigned int, bool);
+typedef void (*mmap_op_t)(void *, const struct bench_params *);
=20
 struct function {
 	const char *name;
@@ -365,18 +366,19 @@ static int do_memcpy(const struct function *r, struct=
 bench_params *p,
 	return 0;
 }
=20
-static void *bench_mmap(size_t size, bool populate, unsigned int page_shif=
t)
+static void *bench_mmap(const struct bench_params *p)
 {
-	void *p;
-	int extra =3D populate ? MAP_POPULATE : 0;
+	int flags =3D MAP_PRIVATE | MAP_ANONYMOUS;
+	void *addr;
=20
-	if (page_shift !=3D PAGE_SHIFT_4KB)
-		extra |=3D MAP_HUGETLB | (page_shift << MAP_HUGE_SHIFT);
+	if (p->populate)
+		flags |=3D MAP_POPULATE;
+	if (p->page_shift !=3D PAGE_SHIFT_4KB)
+		flags |=3D MAP_HUGETLB | (p->page_shift << MAP_HUGE_SHIFT);
=20
-	p =3D mmap(NULL, size, PROT_READ|PROT_WRITE,
-		 extra | MAP_PRIVATE | MAP_ANONYMOUS, 0, 0);
+	addr =3D mmap(NULL, p->size, PROT_READ | PROT_WRITE, flags, 0, 0);
=20
-	return p =3D=3D MAP_FAILED ? NULL : p;
+	return addr =3D=3D MAP_FAILED ? NULL : addr;
 }
=20
 static void bench_munmap(void *p, size_t size)
@@ -389,12 +391,14 @@ static void bench_munmap(void *p, size_t size)
 static bool mem_alloc(struct bench_mem_info *info, struct bench_params *p,
 		      void **src, void **dst)
 {
-	*dst =3D bench_mmap(p->size, true, p->page_shift);
+	p->populate =3D true;
+
+	*dst =3D bench_mmap(p);
 	if (!*dst)
 		return true;
=20
 	if (info->alloc_src) {
-		*src =3D bench_mmap(p->size, true, p->page_shift);
+		*src =3D bench_mmap(p);
 		if (!*src)
 			return true;
 	}
@@ -504,17 +508,20 @@ int bench_mem_memset(int argc, const char **argv)
 	return bench_mem_common(argc, argv, &info);
 }
=20
-static void mmap_page_touch(void *dst, size_t size, unsigned int page_shif=
t, bool random)
+static void mmap_page_touch(void *dst, const struct bench_params *p)
 {
-	unsigned long npages =3D size / (1 << page_shift);
-	unsigned long offset =3D 0, r =3D 0;
+	unsigned long page_size =3D 1UL << p->page_shift;
+	unsigned long npages =3D p->size / page_size;
=20
 	for (unsigned long i =3D 0; i < npages; i++) {
-		if (random)
-			r =3D rand() % (1 << page_shift);
+		char *addr =3D (char *)dst + page_size * i;
+		char val =3D (char)i;
+
+		if (p->seed)
+			addr +=3D rand() % page_size;
=20
-		*((char *)dst + offset + r) =3D *(char *)(dst + offset + r) + i;
-		offset +=3D 1 << page_shift;
+		val +=3D READ_ONCE(*addr);
+		WRITE_ONCE(*addr, val);
 	}
 }
=20
@@ -534,7 +541,6 @@ static void *do_mmap_thread(void *arg)
 	struct bench_params *p =3D data->params;
 	union bench_clock start, end, diff;
 	mmap_op_t fn =3D r->fn.mmap_op;
-	bool populate =3D strcmp(r->name, "populate") =3D=3D 0;
 	void *dst;
=20
 	if (data->seed)
@@ -542,11 +548,11 @@ static void *do_mmap_thread(void *arg)
=20
 	for (unsigned int i =3D 0; i < p->nr_loops; i++) {
 		clock_get(&start);
-		dst =3D bench_mmap(p->size, populate, p->page_shift);
+		dst =3D bench_mmap(p);
 		if (!dst)
 			goto out;
=20
-		fn(dst, p->size, p->page_shift, p->seed);
+		fn(dst, p);
 		clock_get(&end);
 		diff =3D clock_diff(&start, &end);
 		clock_accum(&data->result, &diff);
@@ -573,6 +579,8 @@ static int do_mmap(const struct function *r, struct ben=
ch_params *p,
 		return -1;
 	}
=20
+	p->populate =3D !strcmp(r->name, "populate");
+
 	for (unsigned int i =3D 0; i < nr_threads; i++) {
 		data[i].func =3D r;
 		data[i].params =3D p;

--=20
2.56.1.839.g22a8290db9-goog

