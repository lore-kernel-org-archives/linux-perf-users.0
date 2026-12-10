Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919966;
	b=IFqSIGs4u0kH/ouWa2+gb5ut4fM5fp9Dq4ONsHcVbcOWCiZO8NV4prdwVhsPFb2Oczlp
	 uVGyrXGJBiB3VGmdVq40Nw/y7FtQNJdoS3og2qY5/DMbD3IHjckR5F9Qg8eXqnh0upngs
	 RX7gPwsmPyv5FpRbhowjkIHDEbfZyvKoCEIvLzwHYP4pp81hmAZaxGHya01NuTl2o4zrE
	 bLgxFkYFHNMsT1RBGzuiX2XOm5Nuj2q8nAY6B0oFplB/jxh+TEBhFqMGiAM7Z7/ZzVdcO
	 5A1IutqmvGnE76Ymdpmqnoei6l/0qQ6ZW3fJGVP7CNKiEM+BlZBp9P2fnay5ZiqKiXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9rbmVMuhauk6RT7/BuxdWNH6HE9Yom6LLFGVubFIKV0=;
	b=Z7XYnLIz/pGN7TxnoLgA+tuLqDLRW9Rw3t02NJwI//GM74G+tLtOoZF8l+ZwSfFzdVpU
	 5pmONa6UruJSD04uHn8tQd1KWw38FxidE/jE5gBjOODo6OxBRieDURmMOVPPsVxaCLHSe
	 Va2+eYPXZz/Kmojq5UVlSMHDs8l7+9TxcHUU5JVVmhrfH/6HCUqKP8SSWS4/9vhXy0djl
	 5QFPdUC+6mR4uxpsVQyQ78eTaUXbH7US7xvRykPjEy4rzH1uXy7NkLnZez27HssHZAj7k
	 Q35IgVf76Q+g/EJkl0cr//YqMIAXJtaXoaDe7JJOYY+Nybu9qaGK5jG2xpwRmZPc93g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vOwt3j96;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D61C606A6A7
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D61C606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vOwt3j96
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so764709f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919965; x=1797524765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rbmVMuhauk6RT7/BuxdWNH6HE9Yom6LLFGVubFIKV0=;
        b=vOwt3j96Y8XyPRWQK1rFon6+3pQ0Y6JkGWWQd/C+retgfoRYYYXyGe6/lijgmThLdP
         GfekdEVYZLeX8U+SdTaCS3CKgjjifnShWaJM53IayAXK/TwTBa3UCPItSLMJ2K8SQu78
         jWoxghlkdSRkEqZcieFPMcW9o+IGsLA42Mo04DPys5rEu+B0iTh3bzpZtyU9mUudA1L+
         zI11ElCVke6rEEIAptH/+crb6pIwzQE6nhoeC/o/iaeSgM8u3XORIh3ojbJRmhvokmaQ
         ca4EzidONECCeykWE4wV4vvLMoM/lYpMLVLhR0MXstF89Q58SJMskAO8UX20kBvx7cxG
         oOPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919965; x=1797524765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rbmVMuhauk6RT7/BuxdWNH6HE9Yom6LLFGVubFIKV0=;
        b=RLVEZHxQ9fPQ309rOnYEn3FN6pk9Xtg5gCqtR/3uLWVJ+XFWWERqyemjY+rD7PJNmH
         vkqYNrjx2EykJtqjxpq0hvQmeBpZuNETXQTCQwfCfAQn7ombKRPsWN5HI9ed5JcAeJVG
         9/oB2V6zmDj4jfawNaVLq7wcxYfbw3BPeyju3mpMibVMt+xGOZTtmOTXgzjVnXGq0NEK
         AzshLb4vthMvX+yvR0CBd400cTZvgpcZqOGkukX+hIayeTR7Jx9v+JKCoo+3HVHlP+uh
         7qBoUbGSvv/AgguxTKpQ/wTkQUqnlchuWrzIr14wcfo/m5Z3dqR/7KITwbZcR8EQXh9O
         GhDg==
X-Gm-Message-State: AB4q+uFrAZDlgP53gCFqDzV6pShE5VloACBqwcXXfoC4fh2y4S01u8pl
	ZhgBIfW03+0hgHk9VhIJt9g9ncEppATMx+jjTikF9Q1D8ZtJSNn01TBbQd0E5HKcs60=
X-Gm-Gg: AZFdTZfgDooLp0czcTCH6tOF+OiYj2JQuBkTUIcfR40FrJeOfLIjpKYUdM1pEBwruBq
	GDxf3a37Dp/7+88KdY3AZGr0TED4G9b0QiqjojVTgSZd55kZbUtaITdL4JwDy4P6I4AS93spmg4
	/sPQyYAZ66dsYOySJrYFfJdjDqRgXi8WLEeJyW+zxGEJ+Zgg1Oogu/w/v7J3aM3oQV7PjcnzxGo
	tdmYk30uovfjuGzTiAKB9pqH3SIdCPTug3zkz6+cAf6MK7+bxrOeyQknN58JutukTGgAQf/PPp+
	qOea2X70GOMwV63v9VPZrMup4LvljWqRIEGuu6wdovFYGi+vlljfnwkYxC9uyD1tbW4ipu1+5Ey
	/eQJj8lefHjFemYDHND9wQ9O/SCMIjPYqr5AufZW1DN19jkNBXwIUEZ8Qw+JbC23GxIPAR8eBMn
	xzDyET9WZKNgwKI3qbPTKI5ZE8jlOn0uEqH0cSIBzHoYqxXY6ovNGlQPykKgKAdtpM1joJVxx+4
	jpL22FS+acQswXlABgu7FH93ikqrVDIOMD8G80rMVavYsEoF8802MvjfBLxs/LMVpzmeU0GHui1
	KsC4n5f7yrK03e4Lx3XTmcWUH+8oYx1brg==
X-Received: by 2002:a05:6000:616:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e18ad14987mr7134573f8f.31.1796919965013;
        Thu, 10 Dec 2026 08:26:05 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:04 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:29 +0000
Subject: [PATCH v2 09/35] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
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
Message-Id: <20261210-james-coresight-jit-v2-9-981dc795deb0@linaro.org>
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

To allow the JIT dump records to be correlated with the HW timestamp in
trace, set JITDUMP_USE_ARCH_TIMESTAMP.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 5 +++++
 tools/perf/arch/arm64/util/arm-spe.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 84a5d7392a5f..809da6f1a892 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -909,6 +909,11 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 		goto out;
 	}
 
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+
 	ptr = zalloc(sizeof(struct cs_etm_recording));
 	if (!ptr) {
 		*err = -ENOMEM;
diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
index 8d6a2bde2892..53899c7de846 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -521,6 +521,11 @@ struct auxtrace_record *arm_spe_recording_init(int *err,
 		return NULL;
 	}
 
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+
 	sper = zalloc(sizeof(struct arm_spe_recording));
 	if (!sper) {
 		*err = -ENOMEM;

-- 
2.43.0

