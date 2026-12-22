Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962605;
	b=f18WIWMg/sDDNP6kz/anyymOqr5WVtLTEHDu/7IRRBr2aMIXZky4iwYHVK2OCmBqVJS7
	 mtDvjmhPx0a81gXJNemqD6VWA76RqQ5OvSz/UgF2Lri2Dl+va+fuv66GXjm9MpahCF5DF
	 lSBHpfW/TcBHfkcjhdOZf5C+2p6A40sgsdBsLZeRfRr9+1FScJ7OGR7DfQAM8naF3ibyQ
	 SnMwUw1vB2c4II+f5lG2n0xLhyms+PpNRiPg/Gf8srSO17P0nDYu5e4eMdCVst+Iht+nw
	 rKHkJTvxG4uMtS0swVtID3RGCc9jN6BEweOxB707fkwEkiNCs/VaWs/D92OOe/JdGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=UUGYaNbRgp9dQ9YVzf/YzlYKcdABLmTb1mCjs7NXHss=;
	b=jioEUz0aylwqodcbZmGSjIiEWsrSNkhqlhfiwXyOFjCl5khXFTt4t3al3ZqIIg2ztlAt
	 9/MdKfY6JYgqIrMpWPrrnwq5mEhgTt1BU19DmZO50Ze9Lc26IG0rpJr9kWWmFzHb8MvFK
	 /pWw79iMsSx8lET4uBTOmZUlFmUFlKuTSyDBTiBCUmtVJ+sqYo/KAjroRrmPXFF35NPem
	 xiJyjmSClyilEu8qw7lfO0W5Waw6MMVUubiqLsND7OCI8rl2URGQGcA38JXDXE2WOG/sj
	 mDt5oinhTp10gkvUwKbtZjowWlCN7iAQc1hAOHUn6cGICuGbHjV1fvo9Sxlq8R/aoWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lj15FMSS;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620A8606A33F
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620A8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lj15FMSS
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so2586830eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962604; x=1798567404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UUGYaNbRgp9dQ9YVzf/YzlYKcdABLmTb1mCjs7NXHss=;
        b=lj15FMSSXN5d8Csvy5Kn6pdh2z9LsBxe0IClhvoeY55HPTmomIRTGZWYGKW9xTxJz2
         NoH77YEopj6BAaBjCyeQOIQOAANS2q2R/l7/hf+PzhoYCMV0+fI8ITaPAxKk9L5gMjM4
         HoPxoCvwL7v76e+rB3MxKnpFcfuqpQoaviWFn8LSx8EDMaMwWqiPrccSsazTcVAB1+QE
         gSuaGAN+od+1vYFto13qV4SDBvKMKfnsaMM+cWdEJKsldPiOFJ+TYmkqtZ9aYQZv12Yw
         RSg0Dd0NLyfvkWW5NeKACQiksFrURKNB4wtfkt3uEehzf2/HE/6/pLVoLFd/9NwSKZ2n
         iMLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962604; x=1798567404;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UUGYaNbRgp9dQ9YVzf/YzlYKcdABLmTb1mCjs7NXHss=;
        b=XdGhw3y4x7dNqCDDxrz4zldF6vSkeDmeGwwCbOP/BY6EfIg657jGgeOOr6+3sFY8np
         jNaqixUjE4pXe0/jpefY+sA1uesiy4GVtPl2YYmgetcOIkgDuzXbv1mlSJuzOUNM2wjt
         DLK/GhnAC8EP5PQ251lcUO4lBJpvhhX0ar8gdFRT4rzQWIylmyqhsPRQKw0VAyVObERa
         LLbCiIcQm2gkp5MA7bup38pC2nPEkGWDrl0/FFH5FX65Q0hWaZR1LHNGWA08eFlPD5o5
         2CUiSjaWM/iP0JoiHwBuneNW2Rd16y4dtbaEC7+S56/FS/uljKl9YoZ2BWAzAKPUnfC8
         6n1Q==
X-Forwarded-Encrypted: i=1; AL+hErFi1f7VC+9Ng1Z0NB9RRQcSBFJRf3azUpdY5PlekXj3fxtJRzBEsxlEmKyKyCP+gdFXsp/RPcmqzW4+RiN1/Net@vger.kernel.org
X-Gm-Message-State: AB4q+uE0qZqGsuCWvDhBB+9ayhLkHxL/Kvm82XXq9JsxbnnSKXjY7aNH
	twfPIpuGjBT4K6COUO8cUHuqZ5sSJVCXX6YB3uApdWZvX8fJwjTfBdCt
X-Gm-Gg: AZFdTZdR/HQMi0QGzkpA60Z7f88DqLnHIedG/wWYbBwu07V1LafbaC2S77FBHVR+W+l
	q/8/mqmCc/ErkfV6JlYuv3OJ50EsSPhdPq/v/MmmIqNcLEYIQ++tSUG19GXUpP75jGxVDkT5srd
	M7GpQXtvwY0Wn3Zhx+oT3aHZ/O/kyAXTaMaYdeeoY5FuJRjICXiuH4X8UW00gq/R2xdnc7qKZNs
	JPspc55P3am+sf1CYVisbfovqNFgXWLsUpcL/bHDWdoij8AbnO6CZTXHEb9gh4enF3rdLpo+ayC
	VHeCJHdPabztpq7gtVzDmabFBUIxB/1UNGJNtHPsGT83eO7QuxVmqz3i4goMIJR5WgVJmQEq2OP
	Vi/cAXe3BpKhhxcEtNHv/25IM+1IsfaHc5nvExCjWFkhteiOvyj5/J80ypGCKkNnJw/jBj6g9+u
	GpD4nr0tA5eLWmpS5EzazoGrohgL8h0imNTiy+NlfdY/f8s+kyRt/KS//OmTxezJYQfn5AwbFi0
	YtizxZm84AxMpWaJLXVerx0ujtFQyBUR4XYk9xXCnPUcG/OpNK149G7s/o5ynQfutoUL26xgSgq
	cV+vKogblzMrYujPavm4VZC/5toG/q90515NRpUmtFBhMQyGeEaR+c2YxFHG5jr7c8xpf1aumep
	N/JYKaESb
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr2022980eec.1.1797962604294;
        Tue, 22 Dec 2026 10:03:24 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm37890149eec.6.2026.12.22.10.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:23 -0800 (PST)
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
Subject: [PATCH v4 1/6] perf dso: Look for debug info in perf's build-id cache
Date: Tue, 22 Dec 2026 18:03:16 +0000
Message-ID: <3931478d-42a4-4bed-b576-f535893b0a22@gmail.com>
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

Loading symbols also searches perf's build-id cache. A separate debug
file or a cached copy of the binary can be the only source of unwind
information for a DSO.

When a caller only needs to identify the DSOs in a callchain, libdw
will unwind without loading symbols. Its debug info search needs to
consider both cached files to preserve that coverage.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/util/dso.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index ce98613868e7..6ee3d88f5894 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2221,11 +2221,13 @@ void dso__set_symsrc_filename(struct dso *dso, char *val)
 void dso__find_dbginfo_type(struct dso *dso)
 {
 	static const enum dso_binary_type dbginfo_types[] = {
+		DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO,
 		DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
 		DSO_BINARY_TYPE__UBUNTU_DEBUGINFO,
 		DSO_BINARY_TYPE__MIXEDUP_UBUNTU_DEBUGINFO,
 		DSO_BINARY_TYPE__OPENEMBEDDED_DEBUGINFO,
 		DSO_BINARY_TYPE__BUILDID_DEBUGINFO,
+		DSO_BINARY_TYPE__BUILD_ID_CACHE,
 		DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
 		DSO_BINARY_TYPE__DEBUGLINK,
 		DSO_BINARY_TYPE__NOT_FOUND,
@@ -2254,7 +2256,6 @@ void dso__find_dbginfo_type(struct dso *dso)
 		}
 	}
 
-	/* Otherwise check distro debug locations */
 	for (type = dbginfo_types; *type != DSO_BINARY_TYPE__NOT_FOUND; type++) {
 		path = dso__get_filename(dso, "", &decomp, *type);
 		if (path == NULL)
-- 
2.53.1-Meta

