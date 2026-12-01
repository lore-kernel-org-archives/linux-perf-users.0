Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127159;
	b=wPTB5+hIU8/ITixweA2O+jeaNj/COHeAhN99uWoOc2Qh0kR/FZtHHm05HdocDXuOa1Ck
	 XzfJwaZGqPDf1r13pzFau7TCyZDS60r8BVfs+0KKMmw+R7Iyx0MD0RTsd7VYZKr3AE2/w
	 mAsxmVNkf9DlUWN2Kb84VUDjld0e6gvbZyXwzOCbSkazVl7wzbLmAqbQdMVSOM737Pzn6
	 DjorvrQU733dSvqZuqumlsdMi0shlLFgi2j8NcerrADyZK1wWVjGLIz8cnbCyhk48HlWK
	 3DtsPOxCCOtEFBEEsb2F50LMc2LoFurkPFFnm8cYAG/owZv0IWIJKHzhL3ljHygVZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZM28sHHb+ROvulMMiOvw9/rFPBluNOGnOhYHYnqullI=;
	b=MOfzQGBQBtP0oPJQoljT32XhLV3eMXBReb1vJB9LT4o80q8ms+Mu9QnhCEcY5av1/LYy
	 DFc4AddfzP9+l0cQ56GpB+Siokq/dVEjRjoZjK1oOIiLLnXJyVrOdUDM4HEF2Jl+LS1dA
	 QQWHRNCfG15WwcN8w3rEER8FcqSHgnwASX6ToRJ/yu1/u6BTDq0CzC7LQllXalXnm6LSh
	 jFc+gmtDQFvpmQ8cRf64ut0tYtGhWzK/6dmMs4awJpP7m+n4XFdjQ4+Y+SfDXzBBzZDc+
	 quvP/9KN5SwkZGVAyRF3JL1sFqJKCGx+gyQ8FmHqOOGg4BTnHR9JqhAe3O/QarcPfvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EJWCoDJ7;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C13A606A68D
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 12:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C13A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EJWCoDJ7
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b586b0a795so9599065a12.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 04:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127157; x=1796731957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZM28sHHb+ROvulMMiOvw9/rFPBluNOGnOhYHYnqullI=;
        b=EJWCoDJ7VnIRErsaaEWJKRP0W+6+MLt0cQ9CXqdUc9KAWUBK695Jj6ezQhmjp9MOfQ
         1XiWsjOZS8MwoAk7BM78dfrtse12XWLMJzx5S7j6gPyCqqiF6ohXVbG8Nd5uWw+DdGyY
         D7M3jMTVXuwuji4awUlnzpVF7mp9Km07v7hX4oyB5QFhb2dmJToFj5WGinnEDf2Sifey
         VnMr9tNIVt+pNMwqairzHRYZyrvK1rB/UVuxsAkkN7/+WgMHZayCj3crEx3JBdQnrXtu
         wIwQ4MMQfjBOWaWYnrHhUYT3voIQko0sBxIVUohRMSLKS6F6zEY9ZWS1uguZWoEg/9pR
         QXPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127157; x=1796731957;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZM28sHHb+ROvulMMiOvw9/rFPBluNOGnOhYHYnqullI=;
        b=RbXBxKbz6tS/+aOkqXV1q6Ig8T+IMxDfQ+Z3mnY2an4oaPXWwM6U/FM6f45v2hcEyR
         zkwx926/x5tjeVOVaI7LvG6YvR3ZqmcZAY72ngD7tYLFg9n3tDqD8fog/OZWM7Dv7WGa
         /6E9uCfDNZfpkbgPnf8THJjn0Xvp+m/h005svXB3L2ZYw8ct39Iw07DNYj6Yk89cp+07
         Vn9Q6jaa8MtHSBDJocLdlwasb0ydSIVGBwDkn34lOq/Jzj4ijAvWXxq06apNVZCJNrtj
         GDytC/Jo7ddnEWFqh8V3j5Ed8Vuav44E7DhvV4hYCucth1V0ty+f6/uM876/xSimZxbF
         NA7Q==
X-Forwarded-Encrypted: i=1; AL+hErGsZxeNs4AjUp+4s6+v4Xl1AaFCYdqUuUJF/P61xVbVCCgdse/5Mh9c1pY8LFfwgi3dr0Uk/it5lzbj7CPG6hnN@vger.kernel.org
X-Gm-Message-State: APuU4Z9eNNrJ1JbfKEna+1NNA39cAZfzXUU53yeBLPB3DEY9fSVg3Ax1
	X389WSOANbKIcSWWZ0nZ1Y9C4UcMFErsgGhNReLEwr8ot00DSsZYlc8tFxGR2OgqXDPs6Bxirhp
	sLg==
X-Received: from edqh1.prod.google.com ([2002:aa7:c601:0:b0:6ba:65ba:5a35])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:274d:b0:6ba:92c3:ff04
 with SMTP id 4fb4d7f45d1cf-6ba92c40932mr21034480a12.26.1796127156722; Tue, 01
 Dec 2026 04:12:36 -0800 (PST)
Date: Tue, 01 Dec 2026 13:11:52 +0100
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
Message-ID: <20261201-perf-prot-mte-v1-3-4dc4e1da7460@google.com>
Subject: [PATCH 3/4] perf bench mem: Add --prot option
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Allow callers to control the prot passed to mmap(), defaulting to R/W.

Adapt the page accesses within the benchmark accordingly: load only if
the page is readable (triggers fault-in) and store only when writable
(triggers CoW). Add 'exec' for completeness, although mappings that are
neither readable nor writable are not accessed.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 tools/perf/Documentation/perf-bench.txt | 18 +++++++++++++
 tools/perf/bench/mem-functions.c        | 46 +++++++++++++++++++++++++++++=
+---
 2 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/tools/perf/Documentation/perf-bench.txt b/tools/perf/Documenta=
tion/perf-bench.txt
index c65dd8f4131f..0a3ad2284f19 100644
--- a/tools/perf/Documentation/perf-bench.txt
+++ b/tools/perf/Documentation/perf-bench.txt
@@ -209,6 +209,10 @@ Repeat memcpy invocation this number of times.
 --cycles::
 Use perf's cpu-cycles event instead of gettimeofday syscall.
=20
+--prot=3D<PROT>::
+Specify memory protection for mapping memory buffers (default:
+read,write). See the *mmap* options.
+
 *memset*::
 Suite for evaluating performance of simple memory set in various ways.
=20
@@ -243,6 +247,10 @@ Repeat memset invocation this number of times.
 --cycles::
 Use perf's cpu-cycles event instead of gettimeofday syscall.
=20
+--prot=3D<PROT>::
+Specify memory protection for mapping memory buffers (default:
+read,write). See the *mmap* options.
+
 *mmap*::
 Suite for evaluating memory subsystem performance for mmap()'d memory.
=20
@@ -281,6 +289,16 @@ Use perf's cpu-cycles event instead of gettimeofday sy=
scall.
 --threads=3D<NUM>::
 Create multiple threads to call mmap/munmap concurrently.
=20
+--prot=3D<PROT>::
+Specify memory protection for mapping memory buffers (default:
+read,write). Available values are none, read, write and exec, as a
+comma-separated list.
+The benchmark loads from each page of a readable mapping and stores to
+each page of a writable one: 'read' maps the zero page, 'write' takes a
+single write fault per page, and 'read,write' maps the zero page before
+breaking copy-on-write. Mappings that are neither readable nor writable
+are not accessed.
+
 SUITES FOR 'numa'
 ~~~~~~~~~~~~~~~~~
 *mem*::
diff --git a/tools/perf/bench/mem-functions.c b/tools/perf/bench/mem-functi=
ons.c
index 92f41820137f..84247f83da59 100644
--- a/tools/perf/bench/mem-functions.c
+++ b/tools/perf/bench/mem-functions.c
@@ -39,6 +39,7 @@ static const char	*size_str	=3D "1MB";
 static const char	*function_str	=3D "all";
 static const char	*page_size_str	=3D "4KB";
 static const char	*chunk_size_str	=3D "0";
+static const char	*prot_str	=3D "read,write";
 static unsigned int	nr_loops	=3D 1;
 static bool		use_cycles;
 static int		cycles_fd;
@@ -63,6 +64,9 @@ static const struct option bench_common_options[] =3D {
 	OPT_BOOLEAN('c', "cycles", &use_cycles,
 		    "Use a cycles event instead of gettimeofday() to measure performance=
"),
=20
+	OPT_STRING(0, "prot", &prot_str, "read,write",
+		   "Memory protection: none, read, write, exec (comma-separated)"),
+
 	OPT_END()
 };
=20
@@ -86,6 +90,7 @@ struct bench_params {
 	unsigned int	nr_loops;
 	unsigned int	page_shift;
 	unsigned int	seed;
+	int		prot;
 	bool		populate;
 };
=20
@@ -265,6 +270,30 @@ static void __bench_mem_function(struct bench_mem_info=
 *info, struct bench_param
 	goto out_free;
 }
=20
+static int parse_arg_prot(const char *str)
+{
+	int prot =3D 0;
+
+	for (;;) {
+		size_t len =3D strcspn(str, ",");
+
+		if (len =3D=3D strlen("none") && !strncmp(str, "none", len))
+			prot |=3D PROT_NONE;
+		else if (len =3D=3D strlen("read") && !strncmp(str, "read", len))
+			prot |=3D PROT_READ;
+		else if (len =3D=3D strlen("write") && !strncmp(str, "write", len))
+			prot |=3D PROT_WRITE;
+		else if (len =3D=3D strlen("exec") && !strncmp(str, "exec", len))
+			prot |=3D PROT_EXEC;
+		else
+			return -1;
+
+		if (!str[len])
+			return prot;
+		str +=3D len + 1;
+	}
+}
+
 static int bench_mem_common(int argc, const char **argv, struct bench_mem_=
info *info)
 {
 	int i;
@@ -281,6 +310,12 @@ static int bench_mem_common(int argc, const char **arg=
v, struct bench_mem_info *
 		}
 	}
=20
+	p.prot =3D parse_arg_prot(prot_str);
+	if (p.prot < 0) {
+		fprintf(stderr, "Invalid prot:%s\n", prot_str);
+		return 1;
+	}
+
 	p.nr_loops =3D nr_loops;
 	p.size =3D (size_t)perf_atoll((char *)size_str);
=20
@@ -376,7 +411,7 @@ static void *bench_mmap(const struct bench_params *p)
 	if (p->page_shift !=3D PAGE_SHIFT_4KB)
 		flags |=3D MAP_HUGETLB | (p->page_shift << MAP_HUGE_SHIFT);
=20
-	addr =3D mmap(NULL, p->size, PROT_READ | PROT_WRITE, flags, 0, 0);
+	addr =3D mmap(NULL, p->size, p->prot, flags, 0, 0);
=20
 	return addr =3D=3D MAP_FAILED ? NULL : addr;
 }
@@ -513,6 +548,9 @@ static void mmap_page_touch(void *dst, const struct ben=
ch_params *p)
 	unsigned long page_size =3D 1UL << p->page_shift;
 	unsigned long npages =3D p->size / page_size;
=20
+	if (!(p->prot & (PROT_READ | PROT_WRITE)))
+		return;
+
 	for (unsigned long i =3D 0; i < npages; i++) {
 		char *addr =3D (char *)dst + page_size * i;
 		char val =3D (char)i;
@@ -520,8 +558,10 @@ static void mmap_page_touch(void *dst, const struct be=
nch_params *p)
 		if (p->seed)
 			addr +=3D rand() % page_size;
=20
-		val +=3D READ_ONCE(*addr);
-		WRITE_ONCE(*addr, val);
+		if (p->prot & PROT_READ)
+			val +=3D READ_ONCE(*addr);
+		if (p->prot & PROT_WRITE)
+			WRITE_ONCE(*addr, val);
 	}
 }
=20

--=20
2.56.1.839.g22a8290db9-goog

