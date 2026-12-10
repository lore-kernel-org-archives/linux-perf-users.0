Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934550;
	b=2hXkJ51jnYiy0/1boY2GIZRc5xibPT5g5NUxwCPWYuMlv/Uf69OxrwumkravPDyauM8q
	 8kEraSyVYI4LvZRKbbbyUNrXBiou8ORPbue+kSsmKSpq+TiXc/CziHwJxQ5lSMNRfX+hV
	 PVLSlt97O13uPg4xTYLG5p0nNhdFIDieD0nicqe472fWan7hf8fsbdtilIZQ852kdi724
	 HtPio8WU39cxFLa36o9uHXcQLsdqbTQVCtFTrL8j6FvI48szCkRO53AB6paSoLilM1ott
	 E5gh7WIp7WGLPb/WYEzpR7k70rB7K44ezF5Oc7rGrkLQEXxdKWh6Prmzkr9rHLADulQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
	b=e+M7MDr/UQZzg/OUGNxJ9bN86srm3hIczr3CsfxmAuK1Qxi3AFhVXTZiUfV+AHXlRbl8
	 Hkf2yHofZ02YqW0hW2mlTGjk2SZfEl+mk21nsldTWO5vi3MMxTnw2ue09Tu+RziFYo0jE
	 1cgMRvm1NhuHH5mLRFN7UMktkgE1GKB+uf5L3kzBXney8/Slm/MwwZmTyp3074v/obS6u
	 5A9YJJjp7gvHbS56afd94jGNIxSj/Ff8v1X6wsZAT0Gs1RgHDjT1ghasMuLUWEFZ2X2u7
	 jBtIa5WJ/6AU7cdl5+z7FcyAJ/z/O3eURw7h6Dts5XaMwFgYJ47pkbsLekgGN3kJCTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=ZQYdCFNu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBC3606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 20:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBC3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=ZQYdCFNu
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db23d8892so216381d50.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 12:29:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934549; cv=none;
        d=google.com; s=arc-20260327;
        b=sZvy3CfQ2NOmN330wtpjMR8ps1TVdjWblMs6egB1HAZoqsIciazy+dTXRCUJni+6/h
         cvKFmNgIbvNj4MWz6pBZk/q0ZxKYAIjNl4DdOFGFQGqLtINSrIbhI5RHRyNHM/oywGNI
         8UjG8ypTxStTFqD99P2Zdwjqyr7zwCznflxWHFyfToV/PD9H4r76m3ZYDUyADDJhRNQ7
         rnbiPvNHsum2msWHMwWwSlOcdUI0TXtkQk0D/6tgKU3vojBS6GGl+YYvCCG4UHihLRVn
         DbFs2/8Q0Qw+ZMF5tEk8Bv8iTGBKCYuyAngYeGrhjUHRiyPskuiQUJ7ib+XaS3iZtJwX
         G7gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
        fh=k2ZH4roHUit9CsOVL26PnhWDjUN0vRptHtgIZmWFDck=;
        b=rtbQ68j90hixq3oizmouxzSYOd/TafQ+rluhVWIAJCkFmjmZR5V0VpAVuwFdgYwPS1
         f2EWNIupm4b4uT05mVW3mK46YjRnPP2bU+GYsLelVGB6r0j2PzedhdTnycBktyKKL9CZ
         WqHjT9k4wvDRRVa+gn72MH60JMbgvB6o48b64YmuZTzHF/phE4fZBSDCxXWginH9w/e+
         vnpmFJBKhhRLhOqJZNRMtd8DJEAKYsgFWu7zyJUusBHHlW3dVuvX2QRfa/wIDlo7FrHN
         q7e80yisj0kuiGbew0RTT0V4He1ANmF+c+wf068Q8g9Sg/63iXETgBTH9g47K9GxObwr
         Xp+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934549; x=1797539349; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
        b=ZQYdCFNuldYQXMSDvVqGbaY6YzUb3HEmu00dnJoKAzibGTTbtOgoShrU5q7Ru25HaM
         NOvEbvmtKX0a0aE9gY4J/+ooBKkQ23KsHssJl8BaONNDl7EOqWXrAZtk648ZLoWS1Nj2
         2w0wuIlCQFPZxTcP627gYsSD1GbBeSKF2D37c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934549; x=1797539349;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GOy0OlTAWFgRZdYOjA7jl8IXaY/7E4YXsa3KoIadCns=;
        b=GJ3SdBuZN0hogigLvKOYl1/y6NdZyt1a940BZUBX7cf1i5sn23BoQ0l0Pwf9w3sM3d
         ucZw54a7dEWmpd91dCW0cW2aesWkwzIdu7hxPRuCPoYyri7BTuHcIEO9D079mX/qcobi
         02pbvD+8RNL/k7syCeGrwTd0tkuRSTbxn0XhduVNS/+jU1UomXqqkytnfSvLgTq4Wz2E
         NiR0aQrCZngQ+EqSnCTOcqDF1TVYFn07UxEeS515wLBHUjBKfefMygZrf7c/+ozvibPu
         hhWm4KkUJAbdC0WDmWxqY1FkHVqR1g0wg8pbZ4DO+8t8/5kEI9+IneD7W8bP+JTcsZFZ
         VADA==
X-Forwarded-Encrypted: i=1; AL+hErGu6yO6/Ivv8y8bABOJEtaybULB30II3jf9ftplX3Y8NY3Me3B3iNNOMmMFs9zM+JTY4NmIUUJerHTfmz7mCDl/@vger.kernel.org
X-Gm-Message-State: APuU4Z9Org/0F1PH8L0Lwyt3FuvABmzVBrHHRyfeQjR45YuuFNAVBhv/
	5OHPLLyPRkR7d1jpZjNYH/LvftA8GlTCEivIUisdMNMRrwb4uXesXLrugDxgKgbyZDoJOlmpxUq
	rcbZoLpp2i5ZJoq2yMAPME2YG98bmoAoz91PmWKH1NA==
X-Gm-Gg: AZFdTZdgdFs9IVOTygHR2RemdDnZyuVBp1rO6xN23D8rokr5sOj6oVoiZpY76/QOCyv
	V39Jptg9HRpSlqBR5CTx5L5eeaNkfMb5ojEERu4yTPEOZw5FauiKFynUkiR8F3bmxpstFne4Sp+
	+GNp3GoJTDM3/NXgPhIPxibDgJ5LzutY+HXYQToFufhCNNEC+7utzftoigqMkWCy1Z7pGytZ5jP
	bWZOYHtzF8bFXvs3Mp5KN6M04aSXRicFG6Yu7JfoCjcERwNb3eCUZJ0rMOU4sD6/+vmbMCN/YIR
	ryLwPz1lWcre4CSPwlHA6lDV4x3fYvNcdWroqKqcRJJh8uzmppUp4wT/kIKe9rFHqkGMJ/odbWW
	88j3BbrbvDSzVIpV7tuFtVT4VAPVUhaGNhPGhKv8K3Tvdt37wfQPe46lvsAGooAzjIs3k0g==
X-Received: by 2002:a05:690e:4886:20b0:67d:b023:9643 with SMTP id
 956f58d0204a3-680500d7b69mr215150d50.42.1796934548368; Thu, 10 Dec 2026
 12:29:08 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org> <20261210074926.84472-26-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-26-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:28:52 -0800
X-Gm-Features: Aa3M54rhJcihiZZYVD08Y2C5cUG8QqeavPQkwnr6JxT6llpBuzRuhJKNnnXJPR8
Message-ID: <CA+w=M=SuTNA7QDuhRDZnBB0xmYVUL9hN8Hg7emj1X+jb3RzjcQ@mail.gmail.com>
Subject: Re: [PATCH v2 25/26] perf dso: Free symtab data cache in dso__named_symbols()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> Once dso__named_symbols() loads all pending lazy symbol names and
> transitions the DSO to DSO_LAZY_NAMES__EAGER, the cached 4 KiB string
> table pages are no longer needed for symbol lookups and would otherwise
> stay pinned until dso__delete().

Thanks, this covers the full-walk case I was worried about on v1.
Holding dso__data(dso)->lock across the memcpy looks right for freeing
nodes under concurrent readers, and it nests inside dso__lock(dso)
here as expected.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
