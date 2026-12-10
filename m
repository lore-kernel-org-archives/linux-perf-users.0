Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919967;
	b=glREfLOv47dgInCGS4sVMqFzWB6G7v9JoThB+zY03tgkle+f19UhD6YsBSYW6zRpZpFx
	 V6yWRzSOenNJ4iVxTg1NORSHAcaKILpnrdbdvTVT4pP0I5/yqoIHOrUHhTjjhOrsE8wDH
	 blv0jzEThD1TsV3OxA7bIX8kV7FvB4w2GaduB11wTNEQ5hAHgDIMRS5yblzRjaL2AEK9W
	 EX2oMy0r5g7LwW5ymrDpcIBiFazuL9AsgK9y1QDpteOwd8w/CH6sLUCNrRsfNeCaBng6p
	 UaW/PaGRbBsXJ5yBkAfnGWVk6k1dBz2fYmrOosT92Yjk/RMwrXCSHNSTYZW+umAnjCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=XqjkmMfgNZGBMzqUNuESUkbxBno+SUpnXC2EkRATNvQ=;
	b=V3VkFgSaa1iNkvOo4IdzxMeR6hb/UdPEEhltk1zrwItSofbMn8FY1wo5Dl4CvTpR/GCz
	 PeyLPtBMFegFyrsa/QZVVwuZ0FIbzH065UEN8wP7t/lOu8ryzpd0YVJvh913ABz6LTrF5
	 q5xHhejFXCFaaTNYXbfaFEdHBysOiUKFsvJGX8PVSLZVw7daO52mqwSsxfb2Jr0UNlyS1
	 Q/CB8bDHiNZkbfilnefKlYthLY8Q8jibkb956J/vzSx9/HiWHHHrXgoNt166r3MknVZ+S
	 9Y2lbve77LO1djkYKanNICD1hxAHYQpYUY8r/hL59gF+2q+ivIEGKPktFRYqOoQfU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKxteERe;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE59606A6B0
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE59606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fKxteERe
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e47347279so1463281f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919966; x=1797524766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqjkmMfgNZGBMzqUNuESUkbxBno+SUpnXC2EkRATNvQ=;
        b=fKxteEReZObarA5hvHJEdYdULmYVlx9YCVNCAYUqX1eCgrkHj/MUG8UGusohzgFxV2
         j74c8ntL3QUBd5FhlSflgLVZ7pyQipUmX6OioBW1vmmuo0+904QChdwLHNPxzy9C2uYG
         Hrs4ngOvDQiI57nXfH2FHKeTmPRkxlNZyfeMPjLOOzDARbAiwp1u4oc8EdqHNnoiOcoM
         CUpeD+TJNESBI7ynshiTjZ0TIargIUvfyYQ/MSzKRyEZfI4FwtJGeK9spTpDTfTP5TYC
         EdBFuaaxMzQL6I7kCYYrPiZ3UevkQ5rMd3hUzHe8X6KuTI3rOu59o2R7AemeqkyeFPDX
         +gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919966; x=1797524766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XqjkmMfgNZGBMzqUNuESUkbxBno+SUpnXC2EkRATNvQ=;
        b=OHVZ/YBhUc2KHwpxorCUm6SQ2t/tSrsQSxiuu1s2yHdnPkElG9pvvm4VLVXWPi14IU
         6Ipyg2Otwkcepfb401O0NYgkvyUhZPSi0QUsvGAPMIUwwo8vb+NPH5GLp06rLVL5fBU8
         rvaX3H8JikO9g/B8WkanffuM/7fKneHlCikc9BXKqLz5dDiTnm5439rvRgSHt6AEWVmI
         FDZoO4VXEV6XaF6qxeJnSl1o+4EVNu1Ig0tRXX9TqbzELefFXTwmVhykklniYUogp+GT
         h6+5QxXgDxdhRVv6eaD/rhMneEm1XGnalBEIY4jnP+O7vH9/XcMUiqMRxhzCcpugHuE3
         YzkQ==
X-Gm-Message-State: AB4q+uHTkVjQyr2eskqeacW7ajNggsUe2c98AfrnmfPGHfyWHVhyl3Xn
	N1sSqTZm4vFF0tJgEZdvO8GHFAkw1t1er4LA6b5/6MDz3lt87FXNu9mpmQ+/7eU88XU=
X-Gm-Gg: AZFdTZfsaswuN6pdp/n8KZjEfFydqtc8na/PpNTfaVyxDngPGS+7OwWvOW2Z0FwsZV+
	fJZS+JFpYudU0PG34aSE67g9NfXMyonff8isbqb5I+TGz9pfEkdVDbPVbWMf+gwdJBQS3H+Hk9E
	kmXf5bhA7JHuN1T7pwaI/uOIihILPXy++7xeLAo+xSbinREve8Eb/hm+4JAjFNfjm+p1TiDvH/F
	nH8QbNJv7IGeJQZLYw8Kc02K+5mUoJWjZ3flju2/ZRP5h4ATNhvoWURnpAr/E9l5CYkp5FIR5EW
	JtlwyYx2VwVoxvOSnO4tBXkN2igbcpnjw/6NE/pl5lgZ5kS3s1Yg3mKUzRIZ8hRjDwvh6aOikIU
	bCdE9uvjJULeEGIOyXCnqoTGoUyeB4RP4GEDfdYVPtl46zkQNewA8gvP7Wi2shM3aBTYZf+XwiB
	dbdqBfVDY2f/2clz62yf2ow1kGvQTu4RlOFhNG4hwJiERDNLtMWfMFTLILd+z8oLooac25QUV13
	jE2J5FQm+mPToKTKhgHfS8i+JII19QFebA5bHXFdFDLidU2fCs10E85gVzLgr97iv+jpljsScpg
	3VNruWrnZxj1h/2pQzfBPHuka08SYxrl
X-Received: by 2002:a05:6000:24c4:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4e046db9a25mr12772759f8f.16.1796919966039;
        Thu, 10 Dec 2026 08:26:06 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:05 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:30 +0000
Subject: [PATCH v2 10/35] perf cs-etm: arm-spe: Report error if default
 clock isn't used
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-coresight-jit-v2-10-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Coresight already reported an error if a different clock was used, but
this also applies to SPE so add the same error there.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 2 +-
 tools/perf/arch/arm64/util/arm-spe.c | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 809da6f1a892..5a64c17cf254 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -365,7 +365,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 		return ret;
 
 	if (opts->use_clockid) {
-		pr_err("Cannot use clockid (-k option) with %s\n",
+		pr_err("Cannot use clockid (-k option) with %s, can only correlate samples with the default clock.\n",
 		       CORESIGHT_ETM_PMU_NAME);
 		return -EINVAL;
 	}
diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
index 53899c7de846..834419f04617 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -416,6 +416,12 @@ static int arm_spe_recording_options(struct auxtrace_record *itr,
 				       evsel->pmu->name);
 				return -EINVAL;
 			}
+
+			if (opts->use_clockid) {
+				pr_err("Cannot use clockid (-k option) with %s, can only correlate samples with the default clock.\n",
+				       evsel->pmu->name);
+				return -EINVAL;
+			}
 		}
 	}
 

-- 
2.43.0

