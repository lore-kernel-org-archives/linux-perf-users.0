Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962630;
	b=khdm8v+dJ8RH+boyfq6VwwzyKoy6bntqXj8+dJFtve9Rys/gARtHys0ex/nIXQWYb0dF
	 oFO4cz/N7n4k3+sCY5iE2wtfx1habs+ThwssojVJf+D6X8WrytIBFyHBkzZmvDECxwzL3
	 UAn2BEudyuLXt2EEWzktgSOYhJEc0gYRn33u0hbl8J61U2LV/O1byT7A7+9CQVNJZj9/Z
	 9KRQ0kq5/4EVu36mYdpauDU+RJOIL5aVgS23F2koToJCe/K9vY/62/Rt19kb5AK6bln+2
	 iJCOmJHxOP99ksMHp+VZuDjSkK5YXrLgvu++x+/yTinfCGOg3/mHuzlIDj9s1282MGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=j2RO1xeNScPsKdS9NOd6UX40TyJt05glp4SmToXSQs8=;
	b=U/Yg/OS3j0epIP0f3IWJFHYI0NTXZLD8d2lS1SlytfWvo9sZdK9EWae3mfE/OKTByv2D
	 azMCMnhQlV9KfiheDDV2pwOUm7YHLIbKeA41yMCeTdPJNZIliNS+x4spJGmtnIYgvo4o5
	 WxWf5nIQjkJqe/888iWSST/9a9OfSkyaE9ZH7AzKDeyXpQlly1qUjYIA4bOw6O0zaHQw1
	 KMeDmURp5Lz5V/aPkTBzQCEcmWjWvP7EUbfzUCfcGMjeTyBombs2hpBExpqm9eK45Vrv6
	 jnxj4zoRJtUVPywUxOkZJwl9ospOK2gRAlsHNwZRMHwJ4c/GIGoD1eiojsoeKj8aeQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYugNNPp;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85487606A691
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85487606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYugNNPp
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so1389773c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962630; x=1798567430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2RO1xeNScPsKdS9NOd6UX40TyJt05glp4SmToXSQs8=;
        b=JYugNNPpg4xI/ELXQ9TeI5H5PEuYYtzxQyo3+tGpr4r6xV618mvzPMR9pONHmxl9OI
         WQDgkl6gtwjxc0ikO7ZTaViMhTXZJHCwyI7PXGrlog5TiL0HTdjx9PYM/XgsvJ1Kvnse
         lEkymQBV5qMcMf+15NGFoSKN10skSfTjbmFGce7TcFe3rK+fCscGEkFIU2pv/h9B8Its
         v3g1l5CECqJzuNup5paBZ3BSrkI3MTa14R4v7K5Dozz5w8tJH3vtIa1riu0sXkd79lQp
         M2w0tVhnAK4A5Nh/WxI8ODDqBYM2wO95Mtl/riHhsVaHurTel170nsNNiNwqQQv0utxB
         zk0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962630; x=1798567430;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2RO1xeNScPsKdS9NOd6UX40TyJt05glp4SmToXSQs8=;
        b=FSAGKfO+I5qt6LT7yH0wHJtRpJ0UXGEKwtLtp0WUkDebGtnGtPODBk02WQtgPkmDu6
         ygDoAzkhyp5jZeVZEx1ZYKn7bzxtWUAVgHptSnVo5qV+C/9nKcFLGYPC66qzEpm6GkY7
         Fwy5tfA4gwrDME4zW+DjJzRsiX9vCZRKlCXp3AEwWKcR05lSVuHy9oph66gGXrXG0HTD
         xFM1FmUy9D85m3xA2XOCmIfSYoDOyuKw1swANnO7GH3CXDvnh7lHBbUHPnPBjNrkHzaz
         g53IyOwJ43gypmhQXBKJwQ2TjcJWfjNzgCbAiXTL8jihSaVzHzf0H6DKmNitqOCMMznI
         DfAw==
X-Forwarded-Encrypted: i=1; AL+hErFtyTqt82cnGFnOq1k+IFyxeSo/ZzkDwPkVqzSec30akCqIBPbLHAhSf23+5iQpllnfUMADlA3BZ3TRS9WGTe78@vger.kernel.org
X-Gm-Message-State: AB4q+uHezo3Y66/6XZTqb8ZMatsTfgewaUZZl34sv0XOEfMDqbVfPatf
	vubkkyTTJSIqyEn11Zx4bRKpG546moBEmsZxaqsTq3cAHHEq47czEwtK
X-Gm-Gg: AZFdTZcNI+3/4csxddegi1LLlBUvV6Rm/eABHQxzc0qq1nFd3UFGxXgn6QTMWpDYShL
	2EpnkHfMQZKL6hWyFSYM8kvG7M2rLpFmWS/Gb1Jy0xD+zI0iHfor43nGiTQ8nHRV7/jR15zywEv
	kq/6VhWld9KWzsKZ3apNdHa5T9YGacQ9XysrVUUxVRSwfkta2D94r6ebMgEnECbgKKD7H9OmVrZ
	RDDcMokUdAHwDYbTP5WXJCMa+PHjr4sErHqYxNn6mp0ZEh3VAE4HXCTwHms+R2HxvMx4W5GOYAR
	cGz9qkIlQRmo3UNQ8JHNJnVrgT88j2s0x+tjiuMtfW4Opb5MIS0JFCAymVxavcmIihIzQnE08Jp
	g6fSSeQvFnnraXqOEGTNgdHYSL4GrcDl6xrkiHmSZlnwux0HEex34GMqIrmRxSKqrelO//HPuDE
	ANGfq27VcLKwQkEtr0y9MVpaO1KlDP1GPPwm2AZX+PghH6krrqa4XNRs1RFkjZHKZhjtxykqONc
	SMHkkB01/pQHjC/HejiXaScc7QdCZh+hsQG6nLEuktxL4ljTm6CFPUPB/KD4M+dGRvs6JwMLRCL
	+uy+xMCu7zPSTthB9jZdlnmN/BN0Dcad0EtqL4yrOtoRzPUqqmWiOlduWXoxPSdChD5WcxhHeei
	orfK4rPrx
X-Received: by 2002:a05:7301:9c90:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-38b182e598bmr3764350eec.23.1797962629326;
        Tue, 22 Dec 2026 10:03:49 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm37892219eec.6.2026.12.22.10.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:48 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 4/6] perf dso: Fall back to a debug file that only has .debug_frame
Date: Tue, 22 Dec 2026 18:03:42 +0000
Message-ID: <07701a29-e115-429a-8e8a-1eebd6ea84f5@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

A separate debug file can contain unwind tables in .debug_frame
without any .debug_info. The GNU assembler can produce such a file
with '.cfi_sections .debug_frame' and no -g. Libdw can unwind with
those tables alone, but the debug info search would overlook the
file once libdw stops relying on symbol loading.

The search runs once per DSO and caches its result for both unwinding
and DWARF consumers such as perf annotate and perf probe. A candidate
with only .debug_frame must remain a fallback so a binary's own
unwind tables do not hide full debug info in a later candidate such
as its .gnu_debuglink file.

When only unwind tables are found, libdw can still use that file,
while perf annotate and perf probe need to know .debug_info is
absent so perf probe can fall back to the symbol table.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/util/debuginfo.c |  5 ++++
 tools/perf/util/dso.c       | 58 ++++++++++++++++++++++++++++---------
 tools/perf/util/dso.h       | 11 +++++++
 3 files changed, 61 insertions(+), 13 deletions(-)

diff --git a/tools/perf/util/debuginfo.c b/tools/perf/util/debuginfo.c
index c530aa13dee2..f8d12570cd6e 100644
--- a/tools/perf/util/debuginfo.c
+++ b/tools/perf/util/debuginfo.c
@@ -98,6 +98,11 @@ struct debuginfo *debuginfo__new(struct dso *dso)
 	bool decomp = false;
 
 	dso__find_dbginfo_type(dso);
+
+	/* Without .debug_info, perf probe needs to fall back to symbols. */
+	if (dso__dbginfo_debug_frame_only(dso))
+		return NULL;
+
 	path = dso__get_filename(dso, "", &decomp, dso__dbginfo_type(dso));
 	if (path == NULL)
 		return NULL;
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 14c0603e575c..bf0e96c23cac 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2257,29 +2257,43 @@ int dso__read_build_id(struct dso *dso)
 	return ret;
 }
 
+enum dso_dbginfo_level {
+	DSO_DBGINFO_NONE,
+	DSO_DBGINFO_DEBUG_FRAME_ONLY,
+	DSO_DBGINFO_FULL,
+};
+
 /* A missing build-id alone is no reason to discard a candidate. */
-static bool dso__is_debuginfo_file(struct dso *dso, const char *path)
+static enum dso_dbginfo_level dso__classify_debuginfo_file(struct dso *dso,
+							   const char *path)
 {
 	const struct build_id *dso_bid = dso__bid(dso), *longer;
 	struct build_id bid = { .size = 0, };
+	enum dso_dbginfo_level level;
 	size_t len;
 
-	if (!filename__has_section(path, ".debug_info") &&
-	    !filename__has_section(path, ".zdebug_info"))
-		return false;
+	if (filename__has_section(path, ".debug_info") ||
+	    filename__has_section(path, ".zdebug_info"))
+		level = DSO_DBGINFO_FULL;
+	else if (filename__has_section(path, ".debug_frame") ||
+		 filename__has_section(path, ".zdebug_frame"))
+		level = DSO_DBGINFO_DEBUG_FRAME_ONLY;
+	else
+		return DSO_DBGINFO_NONE;
 
 	if (!dso__has_build_id(dso) || symbol_conf.ignore_vmlinux_buildid ||
 	    filename__read_build_id(path, &bid) <= 0)
-		return true;
+		return level;
 
 	/* The ELF reader retains note padding that the kernel and libbfd omit. */
 	len = min(bid.size, dso_bid->size);
 	longer = bid.size > dso_bid->size ? &bid : dso_bid;
 	if (bid.size != dso_bid->size && longer->size == ALIGN(len, 4))
-		return !memcmp(bid.data, dso_bid->data, len) &&
-		       !memchr_inv(&longer->data[len], 0, longer->size - len);
+		return (!memcmp(bid.data, dso_bid->data, len) &&
+			!memchr_inv(&longer->data[len], 0, longer->size - len))
+			? level : DSO_DBGINFO_NONE;
 
-	return dso__build_id_equal(dso, &bid);
+	return dso__build_id_equal(dso, &bid) ? level : DSO_DBGINFO_NONE;
 }
 
 void dso__find_dbginfo_type(struct dso *dso)
@@ -2296,9 +2310,11 @@ void dso__find_dbginfo_type(struct dso *dso)
 		DSO_BINARY_TYPE__DEBUGLINK,
 		DSO_BINARY_TYPE__NOT_FOUND,
 	};
+	enum dso_binary_type debug_frame_type = DSO_BINARY_TYPE__NOT_FOUND;
+	enum dso_dbginfo_level level;
 	const enum dso_binary_type *type;
 	char *path;
-	bool found, decomp = false;
+	bool decomp = false;
 
 	if (dso__dbginfo_type(dso) != DSO_BINARY_TYPE__NOT_FOUND)
 		return;
@@ -2312,13 +2328,18 @@ void dso__find_dbginfo_type(struct dso *dso)
 
 	/* Maybe debug info is in the same file with the symbol table */
 	path = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
+
 	if (path) {
-		found = dso__is_debuginfo_file(dso, path);
+		level = dso__classify_debuginfo_file(dso, path);
 		dso__put_filename(dso, path, decomp);
-		if (found) {
+
+		if (level == DSO_DBGINFO_FULL) {
 			dso__set_dbginfo_type(dso, dso__symtab_type(dso));
 			return;
 		}
+
+		if (level == DSO_DBGINFO_DEBUG_FRAME_ONLY)
+			debug_frame_type = dso__symtab_type(dso);
 	}
 
 	for (type = dbginfo_types; *type != DSO_BINARY_TYPE__NOT_FOUND; type++) {
@@ -2326,11 +2347,22 @@ void dso__find_dbginfo_type(struct dso *dso)
 		if (path == NULL)
 			continue;
 
-		found = dso__is_debuginfo_file(dso, path);
+		level = dso__classify_debuginfo_file(dso, path);
 		dso__put_filename(dso, path, decomp);
-		if (found)
+
+		if (level == DSO_DBGINFO_FULL)
 			break;
+
+		if (level == DSO_DBGINFO_DEBUG_FRAME_ONLY &&
+		    debug_frame_type == DSO_BINARY_TYPE__NOT_FOUND)
+			debug_frame_type = *type;
 	}
 
+	/* Unwind tables must not hide full debug info from annotate and probe. */
+	if (*type == DSO_BINARY_TYPE__NOT_FOUND &&
+	    debug_frame_type != DSO_BINARY_TYPE__NOT_FOUND) {
+		dso__set_dbginfo_debug_frame_only(dso);
+		type = &debug_frame_type;
+	}
 	dso__set_dbginfo_type(dso, *type);
 }
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 2a47b6002e3d..04a2f11e3f28 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -351,6 +351,7 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 is_64_bit:1;
 	u8		 bintype_searched:1;
 	u8		 debuginfo_searched:1;
+	u8		 dbginfo_debug_frame_only:1;
 	bool		 sorted_by_name;
 	bool		 loaded;
 	u8		 rel;
@@ -1045,6 +1046,16 @@ static inline void dso__set_debuginfo_searched(struct dso *dso)
 	RC_CHK_ACCESS(dso)->debuginfo_searched = 1;
 }
 
+static inline bool dso__dbginfo_debug_frame_only(const struct dso *dso)
+{
+	return RC_CHK_ACCESS(dso)->dbginfo_debug_frame_only;
+}
+
+static inline void dso__set_dbginfo_debug_frame_only(struct dso *dso)
+{
+	RC_CHK_ACCESS(dso)->dbginfo_debug_frame_only = 1;
+}
+
 bool dso__is_object_file(const struct dso *dso);
 
 void dso__free_a2l(struct dso *dso);
-- 
2.53.1-Meta

