Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260536;
	b=zEXJGUJfhOFDoGHwVC2qft6ZknBdrQkdjEiOBkak1Dn6vnHioq2FLbnY34UISUXCMPBQ
	 ajgNZMpakyQCHPJYsNgsOwHcVcdo8/yo4pVow1vpBE3BaKf/Nko9HF2oxOexoRv2IeDRi
	 dCWMy27yIabNWrSKINN27nJnO9d5qNoMdK5+jsNlLS9y5QSUPPc0rbna2AG0qmS9JMrFp
	 8l67GZEz5o8BjhJdRUs4KlRIX+V3vi7S4ABYWuUW6Rk6LrU7RmSnZ90vYUbHY/GXEFWQt
	 5G4KXRiUJM8viL0DGmhE2ASYl9vr/4rhwvCETcK73F5mO6tGmKlJlGVLUHzBqhQxxJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=xwSiBua/2nMaWsLnL1eq1Bp4Ov/qxyrhlp3ugt7Sw0c=;
	b=ANth07mm5JDyFZ4n1nIfKAw/7mfhqLeqcV3Sok34/XD0WRX6TMTTIrMD0Yhkllld/ZT5
	 z35HzPvVzUIX186uztUZnzxJ4kfjQVbsGc/3f4CuuwbgbFhpX+nIgzyuPMcA51EumgT0x
	 HNsYXaykiq/+rhvBankwY+AzV1/qD/g0iEKO/w4r7mcPDkJEEREqBGbxSnSjHrMl8Y6tN
	 7ZByh4ytHE6+7C+qJASYTdofVmBS/6NcwJ8oAtjqals0p4gX+ClnhQ/gvaJyUdFW+MOCF
	 1EmoHEE+/syck1IV8wJBilIZtvbnsqJTPlk6ol2WdBKwxbmHQWA7xnuREnxkghu6yHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="MhLM6/VJ";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03D060A381A
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03D060A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MhLM6/VJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35391345e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260534; x=1797865334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwSiBua/2nMaWsLnL1eq1Bp4Ov/qxyrhlp3ugt7Sw0c=;
        b=MhLM6/VJIdLyMBTSe368foWFMK+dRUJMxWNIWnfQwQRSJw4Avn1+sjUpIGGz1X35l2
         XB6j2D6muNIe3apyZ83/CEicagWMgWtq4xk+PLrAARt3oBX/wKUyWBwZsHAAhfuKgyME
         +EvNND8BvcHbH4WUiYCZzZHcgfnv1voc/vuBzMPk5PI7pnCBG3D6pXjWI5K3zemXw/A6
         aWKU7JiDkqelSXXC1T2Jlr4AFi7z/Y/ciY61YU2T551pRcN8Zlk/1xFjH+GUeQpgQX4B
         rPgGuBnNLDzJc7NWk1IJkL6jXsCQtrr8p2N8XWkceGA/12FGsUYrnYekq3VbmnbMBCPh
         bHog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260534; x=1797865334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwSiBua/2nMaWsLnL1eq1Bp4Ov/qxyrhlp3ugt7Sw0c=;
        b=woSfKrKB8JIcSGv6HMhKjfP/tro6OiKixQcPx3ewnXVSqhDPOmJ3yTRi0F4ttI40xF
         GF5rN7JK7vBmcwmi3wLJOaoDo4maZdsEPYEnqoIhaJLcjblWlIPOZE8g6Mz96vZEP4e3
         WHXAG3ql+iMaG4NDNcmSVLzR1Yb8IgA4mbw9ltOqBAycJwnZyu5sDEeM6HAeBjVQTcy9
         v5xqCAPXNasuruLdAbtf6OdHuJQ92qmwr/QmZe6cjRImoIZpheIgVhZNrvLSJ1lbpEMJ
         pbshdTW4PRSluzQ0L/O0vpgmiSAzFQH2oeLV+WX9tv2tFjjlPp6/cwepb5Wq7i08Th8+
         dosA==
X-Gm-Message-State: APuU4Z+s+5xdLnCX0hRg3GxdvvOWXqtRK/b7Zp6SgkdoLLSlvhN6//yL
	7uPH4JL7KMnHBjKwnlc5X0jCWe/pw+SDVH6r9CsZbakfHDqaDz6pPNWlT1yI0UcCqmycPopeYsn
	1yuCW
X-Gm-Gg: AZFdTZfHeKWsz2I3bzCshi2Yz1jrBudJsp7XpKeAQpRAk7eKQTo21V9AWfA7XWN7h5j
	dlNuNZmORdGmW7tsvHx3PIBm0NHZ+75y5iP2BJcQD4YYLvDTRVMW4xMcHFWLy3V92IZWnfb8Xn+
	/5Gkz0zbQHo48hi3uSdOADM9aOJpW5Urx+94ZGZmJfSwHXdtUMulCtHWV4oElV7EMJK6eJRyUTY
	3hodutT4KKZujE7akbhlmTyuy6nXMRndj0ex8GL6I1VJeXGIPVJ1kCLJ/KpfPUO9Iz8T3uI4gHd
	mcaXGTS4W+lkOPLWWmjRWI3E+fhXtmbWeWdbqCbjAxpuHQCTVMEop2SMuj9xFZw4+y1XKBP4WZs
	slpI1iWrd/P0LXqVj0dEnLvWmvZwmqpizGpSVPtVLmToM/DHGfPvd414r8k0fXNC8sRAB9G00Jr
	ChvPeEvyjPehz9KXmxO18l4eNhRsQF09ZHjuP2XLX+NV1e1lErVYeRw3EBce3DUzmCxgm4p2EZs
	aCYmHsQQIT1BBFK/uNDyziB8prU0sBIjCdAdLioewfsN6m5ouBPiMsiQNh33mvgsvIESbY0+7Kr
	LJQidzHJV+RQHUyan7SdWAaoIo8/DHnOTbWM2U6fbnJwcq0Zy6sTcQ==
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bc368754a5mr110546845e9.5.1797260534196;
        Mon, 14 Dec 2026 07:02:14 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:13 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:15 +0000
Subject: [PATCH v3 10/36] perf cs-etm: arm-spe: Report error if default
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
Message-Id: <20261214-james-coresight-jit-v3-10-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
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
index d061173e581c..498f63b5ee6e 100644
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
index 186e0d3c7f7b..9f3097c0c880 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -417,6 +417,12 @@ static int arm_spe_recording_options(struct auxtrace_record *itr,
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

