Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597265;
	b=2pOST1HH8mCWOUxq8h2fwgDzaUnsl/fcQ3RKGNfeCv+ZM8uAzRCi/c0QM9bHIsiqjak5
	 ztvcDmHdYdbD2pPwRDLzsdIYxTffSP45T/CAc4b+kdnmCswoL1mQCAOZs7Ta2OnhYDf/u
	 IVS+hsCCCTAbiaaePpufhsIOhdwi4xXdis2s9EUylg24wRoSSSAiFNPM1zMMYPyUtBqV0
	 Zin2Vtd6eBDkZSoE1v01IiwdGYD7oW+c0/gatPj+7E3Ka4gukNyDx8ySdklPbVqqiP/yh
	 JEhLwnUhzx3noZyyj/Mjh10pCpaldhwFrIzJos5VGncNpIJDEZrYBgNe7tbvlLoieMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RH3Yyf94BAm9HKmIESBJrdWTd+kgzkQviqH/xtSJHP8=;
	b=gLx3Wj/Y1f4dZZackoie2QTbAG02WENgvJ/85ZFO+cnyHnlGyQy6SUAjoiJ0j9mNy4js
	 19lVMUHk2xvx7Ii1lXNdrdGmrhSo/JLzNRN3S8TLCiE0lWwTItjM+hwrTH20iwHlGonF4
	 IbYvExVdZAP0jsbRr09fUxygdiI/kTSVuDOsZK6eXMota0MWH67WR8CT0hAwihTYpF1fW
	 ssJPFyj9OFCneXq3jp3DiMlR6NwFgTy36uVD6cE1xdXnhbc96e1LwxlIGJV1jkrfIYROv
	 zv4ofWiCXLF4NJShKEmtUDcqPC6SIfXzNzfC8YUCR822xCSrXQ7X1l6X/AXWWVCKOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GLuJ/GQV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47A960A5BD3;
	Sun,  6 Dec 2026 22:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLuJ/GQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C191F00A2C;
	Sun,  6 Dec 2026 22:47:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597264;
	bh=RH3Yyf94BAm9HKmIESBJrdWTd+kgzkQviqH/xtSJHP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GLuJ/GQVe0NexOoQyhVOh8Ikzj88dzIWqVaMpzmaS2+FvD+I3BnZj6DgiO5wLTjmU
	 Z0rYFdVZsgZI0i9xgTklZJKCPjt2p8rHzzDqTqtkXo3gf91qQXw+8cKiaIBdp7uvmQ
	 SvhLzFNzYrPse/1ws5EsRPjs8tr5lxIHl2Z9eqAST4iSweQoevvOKrWatZiLSFsCDx
	 zoPt976j24eLqkWnmOAUfp3EifxWQKppiWD/ulSBtMn3WKIEWNgY5essIczZ4CwkVr
	 o+cfVsLWhFDyr5oJ3oNWu0q6FuI+63UH9zYjlbPWs2SdGMCF9HA3YqYliKJMqb+K1Z
	 IwMCE/a6VorkQ==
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
Subject: [PATCH v1 20/21] perf symbols: Use dso data cache in dso__load_symbol_names()
Date: Sun,  6 Dec 2026 14:47:30 -0800
Message-ID: <20261206224731.3306351-21-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Use dso__data_read_offset() with dso__symtab_type(dso) in
dso__load_symbol_names() instead of opening, pread()ing, and closing
the symbol table file on every lazy symbol name resolution.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/symbol-elf.c | 41 ++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index e623fb04cfbacaa6..5328b8e64421902e 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1633,11 +1633,22 @@ static int dso__process_kernel_symbol(struct dso *dso, struct map *map,
 	return 0;
 }
 
-static char *read_name_at(int fd, u64 off)
+static ssize_t read_name_bytes(struct dso *dso, int fd, u64 off,
+			       char *buf, size_t size)
+{
+	if (fd >= 0)
+		return pread(fd, buf, size, off);
+
+	return dso__data_read_offset(dso, /*machine=*/NULL,
+				     dso__symtab_type(dso), off,
+				     (u8 *)buf, size);
+}
+
+static char *read_name_at(struct dso *dso, int fd, u64 off)
 {
 	char small[256], *buf = NULL, *tmp;
 	size_t size = sizeof(small);
-	ssize_t n = pread(fd, small, size, off);
+	ssize_t n = read_name_bytes(dso, fd, off, small, size);
 
 	if (n > 0 && memchr(small, '\0', n))
 		return strdup(small);
@@ -1648,7 +1659,7 @@ static char *read_name_at(int fd, u64 off)
 		if (!tmp)
 			break;
 		buf = tmp;
-		n = pread(fd, buf, size, off);
+		n = read_name_bytes(dso, fd, off, buf, size);
 		if (n > 0 && memchr(buf, '\0', n))
 			return buf;
 	}
@@ -1665,7 +1676,7 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 
 		if (!symbol__needs_lazy_name(syms[i]))
 			continue;
-		name = read_name_at(fd, syms[i]->name_off);
+		name = read_name_at(dso, fd, syms[i]->name_off);
 		if (!name) {
 			pr_debug("%s: cannot read the symbol name at %#" PRIx64 "\n",
 				 dso__long_name(dso), syms[i]->name_off);
@@ -1683,15 +1694,13 @@ static int read_symbol_names(struct dso *dso, int fd, struct symbol **syms, size
 }
 
 /*
- * A name that cannot be read becomes "[unknown]". The file name is built
- * again and opened in perf's mount namespace, so lazy names must only be
- * created for a symbol table file that perf opened there by that name.
+ * A name that cannot be read becomes "[unknown]". Reading via the DSO data
+ * cache opens the file in perf's mount namespace unless dso_binary_type
+ * requires nsenter, so lazy names must only be created for a symbol table
+ * file that perf opened there by that name.
  */
 void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 {
-	char *filename;
-	bool decomp;
-	int fd = -1;
 	size_t i;
 
 	/* Another thread can load the names before the caller takes the lock. */
@@ -1700,17 +1709,7 @@ void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_t nr)
 	if (i == nr)
 		return;
 
-	filename = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
-	if (filename)
-		fd = open(filename, O_RDONLY | O_CLOEXEC);
-	if (fd >= 0) {
-		read_symbol_names(dso, fd, syms, nr);
-		close(fd);
-	} else {
-		pr_debug("%s: cannot open the symbol table file\n", dso__long_name(dso));
-	}
-	if (filename)
-		dso__put_filename(dso, filename, decomp);
+	read_symbol_names(dso, /*fd=*/-1, syms, nr);
 
 	for (i = 0; i < nr; i++) {
 		if (symbol__needs_lazy_name(syms[i]))
-- 
2.56.1.987.g2ec0ab4260-goog

