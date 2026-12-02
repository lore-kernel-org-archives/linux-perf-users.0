Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182505;
	b=aWvSHlLRTqvSgXn4Aki1nUMgCK7QTtLdzvGuPqQdEMAgrZQj3OhHi9xYP85jARsXm0w+
	 HXnACw3bxuaZYT3KkWUS4x0mHcbRe+yvFJzl/Sd7NBNDfZ1PaWlYfOUxmMC06ndovmMcV
	 eQabEijKQPWN3oEx72jXjATIWlWucArkSy9TrhNUzwprSWaraEXqOROCCc7aivVsJUnli
	 Iae09fy57YsyQILqWRjk/zi6zhfamLNrRF31BMEaUz3R5A251NLcLeXVRP98nXaGWYW9z
	 RC2bq0MVuhW9rv/SahDr2RV3fOIod6P66sTEOR25xkQYRgoLmZJWtXF88V4GYQEOZPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:Mime-Version:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
	b=uhcn0kidF0Usl+vljLYKnTkOleMJlrqer3ZcCnpkcKtrhKBhmzGCySnSPLhqsFAR7to4
	 J17aT6Z04qE8RYOVKYzRXapW52WLivgf070X45i7CgMWUS+sqC+m6lJFoJdVXR7UT1Gcs
	 2ctt2mZbYwBhkLMtqwfRQmftmszUs6Kt10UQb3nfgxTWzQPzZMCZ/bk29RNthioT5fezE
	 1nIpp8J58ncnlR3YsGsxZQ11VkCuXijm5O5qxKH2VJ751LRS6D4tIUR+74VjhAPbS89jO
	 CQcIXFC7wRtqbZSyj08853n7xlfP+PPa2revxRzNek/5W7XQeFF/d86cBISpdtV28Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="b/avgfeV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FD7606A32C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 03:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FD7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b/avgfeV
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso13476732d50.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 19:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182504; cv=none;
        d=google.com; s=arc-20260327;
        b=L7jECb5unzVo7UoCvqeqNDYZtp9JNYIxi6FRwiD2HsH4pWRqGVDGJ85cD5HKuq/bfg
         b50ENsJdX2pdpJqX6DtD1TmptgkLeKiGg8mqnH2eWV1k8EUDSY8se28QpRO6UfZWudkI
         IAycxfLtpdpLIjXgejDE+C3iN8BkFFjT1Lp76FrdRKILt/Y32c84+eRMMrMic0LkBMv1
         D0ee6+RGtZaDjNofFbUohmCvsWn9rBTNe57HagfmpNy8lWscHdQARjHsgSz6e+rCfhBS
         9jbgCOMPgh6Xwtq52d+tpk3XdL2LociGyGGr6sjZZ4CcRdfBJ+Nw83f6lN9gB2wvmi00
         Jufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:in-reply-to:from:dkim-signature;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        fh=YgZkjfsgk93oEMHBPld4nLYcBNcCUALhWI5PLfsC1YU=;
        b=ZBSvs6loIgQGrzHkfcm4dLQooo+tPF0BR/tY8ijTxAiiCmhmIUoAaPI+e0XqtXG9up
         qVMG4tO0BDKv3JDiSzWvwV+2rWQa4OGoyYKu4UZTF9F50+m+4sHai7UvorvbKnNX1qju
         WdfZZjYnzRqIqp3xJtQ0qcDLgGTZZVE/2PALVuhz7RasQ7jeSUIG1F6u3zGcVgOtheRF
         6t0gB8N1hBT+lxfeH/64zzwv5OvwnKkgLX0+rOfHPXcNGrbqLS0lk4TXnEfs1TmKKJXG
         zOU5JAEJG5EotKFm5myTrnSFnory2BBaafjbrFtMy845L5fR9DYxGKpXYvdwUBg4sShV
         3clA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182504; x=1796787304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=b/avgfeVSnsOLIN78Jrk1jpc3Jcw3YpjIJVaR8GgiMIQcoiW4E0jBO3WK8aYn8BKNv
         Dnt5/H0OPgoMIOBmcllZ8UK32yzwTl0vpiUp1JnF7JppnWiRM+HKlH3K4AHPQjnOb6uI
         UB2Hc/RUl1kja0Wjqu9VBQWYOo9U7kAcitM8J1Tdi7gTJtBCNa/t/5xZgz0js4sAV5UV
         C0gTSInO+Mggd8hhaKRXoG9kdiNJ9RxTH56ZyJudm21y3SBbSteJ+5Nsia9cKiwJdZMt
         AZlU8FeuNHVnlk4rrEXp1dEgUSS/hxfnMaI0m1dIs2fBx/FkyVd3FexVeY2X5M2eIHfI
         XHxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182504; x=1796787304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=wjEAip3uKZuinWhbYyHAzCWc1MMnExj6sF0BfRvB/xwYEGCMl0QM7w6mhjPcLmuZJZ
         U5J5fRXw4ZV31TOYCw5Cad+5O3W7XJI17QcxxtHvSnTjRH6x4wnUzJ+rF5cOB0I8etBS
         vC5Hm/jgtiSvElvoCAc79vuU6tLL3zaEIIUxTK1pmmyVfNWXWgFguYWLOKH9yq0Wx38/
         3vF0DhwrQ4XZRt5dPVyX8FxfH0svkGLju7yq5UA82v6EVhT66FI9/BctxA13UFvf9Lcr
         86hC0dbwFF5f6T7q9CsYZ5OG2TtXyEQUbkp5vs8+ymE+sTFHMouDb77SeBxB3m+8pNb8
         4BCQ==
X-Forwarded-Encrypted: i=1; AL+hErHcKZHFBTlQ1G91cjxG0h4jgYTsOEKGI2diPfF0mWC4GTqk/qWNZfDVlxaYZpnQ9yarwRAAm0UB0dwriFIzMozD@vger.kernel.org
X-Gm-Message-State: APuU4Z83gwZCdxa551Fmmm43q0Bit+uc084Gd8S9HJeuyH3NcpKWkLBX
	ql3pQjyxX3jtuegAGGoyDAp2+MKKDXT5QfgkN6Dvx+Aagac+k8V9UVmFdIOqgDnAJqqsfmsX9QV
	OP6TEd2SO51vtMVcKWG1Qxz0fmGZLKDeoB6gRxun83Q==
X-Gm-Gg: AZFdTZcvc4rm7EaQQdLMXVLbUS7NPjLJW1efsBMMlZ5K5/XkhKTC9p0i/oJuTw3fbM9
	VNb3JRJh7gmjOSjn/MtaEQlXt6/hKWpfU35oR50Ql5LpVu3WwzXQeFnzqcYNMQDHLFJs1MNdYnZ
	ntVbzikRt//JnX+xTkF/XZVIoVmi5+Ft/4l7Cxc/7OxQpvPLxfU5nPy9E4mbik34LRtrzeQPDlT
	JRQlzjH0h6J7YuHuwUJNc0CLOtBU+SYIvvXcduwjzvMDS0Dw8F2ISD823Xe6UMbdsRQ8vKndFMK
	dXWQR9LItU6X534CdLUl190visfc98yFQ77bkA38stzGYGMkl0YPkfvO91OsyskTPSiMadwZow9
	G+4BGkcEXfAWOT1kRgMsXhFBmJ+ZKHvQhs5g=
X-Received: by 2002:a05:690c:e3f3:b0:8b5:633a:d5ac with SMTP id
 00721157ae682-8b5633ad6b9mr96961567b3.94.1796182504195; Tue, 01 Dec 2026
 19:35:04 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:35:03 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-19-zhangzhanpeng.jasper@bytedance.com> <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
Date: Tue, 1 Dec 2026 21:35:03 -0600
X-Gm-Features: Aa3M54pQLKVOwp4EmEnJcuz13pWfpfTDtqJBCvIyW2mYBcDRiuqmFzhBgJjKt6M
Message-ID: <CACnXVnfdFzyqsMCkrAMvuQmMPMFP6LuAwoRBREg6SKpnyBhBOA@mail.gmail.com>
Subject: Re: [PATCH v13 06/11] riscv: enable NMI-safe lockdep irqflags tracking
To: Clement Leger <clement.leger@linux.dev>
Cc: pjw <pjw@kernel.org>, palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, 
	alex <alex@ghiti.fr>, "himanshu.chauhan" <himanshu.chauhan@oss.qualcomm.com>, 
	conor <conor@kernel.org>, "anup.patel" <anup.patel@oss.qualcomm.com>, cuiyunhui@bytedance.com, 
	"atish.patra" <atish.patra@linux.dev>, peterz <peterz@infradead.org>, mingo <mingo@redhat.com>, 
	acme <acme@kernel.org>, namhyung <namhyung@kernel.org>, 
	"mark.rutland" <mark.rutland@arm.com>, 
	"alexander.shishkin" <alexander.shishkin@linux.intel.com>, jolsa <jolsa@kernel.org>, 
	irogers <irogers@google.com>, "adrian.hunter" <adrian.hunter@intel.com>, 
	"james.clark" <james.clark@linaro.org>, will <will@kernel.org>, tglx <tglx@kernel.org>, 
	corbet <corbet@lwn.net>, rdunlap <rdunlap@infradead.org>, shuah <shuah@kernel.org>, 
	yuanzhu@bytedance.com, "yang.susheng" <yang.susheng@zte.com.cn>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-perf-users <linux-perf-users@vger.kernel.org>, linux-doc <linux-doc@vger.kernel.org>, 
	linux-kselftest <linux-kselftest@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

> Not sure if it was already suggested but I would fold that in the commit
> adding SSE itself.

Agreed. I've folded this into patch 2 for v14, so the SSE entry uses
NMI-safe irqflags tracking from the start.

Thanks,
Zhanpeng
