Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213465;
	b=OZcNWQilIYTvk4pYpv6xvN3DpKHAWODWXiRlH1QdeW8WEx4snTbIQWIoV5BFNU5ZLMNl
	 MsX0H6iuuZjXtpsw7BYBqQxsbogSAe1WEd4a9iwBrYuIMhVQ5AFLzU49+YPKC44SCcQ6R
	 07gYdbb4AyC0NfcafYjgMhfBo6L/B/6Am1yaQS8Mj00QszCZXMbapdJDekgr2V/Ye8H/F
	 fvYKClq1FBHX3VJPmX+0gbFAom3zMQlb2lp4KKM/CSHVNvTeJBxlY3Y7eBzK6SdIYaPCT
	 nDwtznxXpWYuooqGi/x/aK0ty/UNl1VIL3DtecNT80VLAB5ByI5INrZV6wPnYvQyACw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
	b=zuacmm0PMh5DR/xVSmQ7EohwtgJGk8egJL07L89wlHmmdgjuZGZLMS6jvvuMpkyi1w//
	 q7NBeRcYkjr80X4PfqXrin/oVz7urV+N2SiAf773woieHz/1EomEMYutnrOXHNIb00gSJ
	 mVKBdQZVE/fzd8jAUCoy6zSdrc73h0fh8WbyHeVFB/nvDr5okKJFEs1tYNl9Sa5U93RRQ
	 l7WIh7vGmF1tejchDH91UrcFbe59x8zZfNOXg19UITpkMVFWOq7SnmMRSoOH8a4VgEZgs
	 dV1KxkqxvsfQsmSsUzdBWKPPEqQpaBv+d0K1pFLWO/3J9J2lYo0U9uhMHi4S/Tgbcpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZMEiKTX;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C780606A337
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C780606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZMEiKTX
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so22389093eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 04:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796213464; x=1796818264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
        b=lZMEiKTXnXJqYgWlkURDBSiq3tuegWZtArNMF3m6vEle4sWuEZyUBCNX807AnVsf1N
         Hz4+SK/mBoxajlNkSuEH5IOAY/BaXGXKdwPj52+HygZw0/0zDWonnvXKQyoiW5Sz6Qh5
         zfqTRep/KOczmfEuix8rjFwgEHrFZcv4Q7hvYA7/9LYcFJLMdUGvw5KVVVQNcpk9PfA6
         kZp5eaCwOoMMdsfKSlWMy9hC0dMeG0CMjkz29UtWctWvP6cqxAa1GtzHNx7peBxaK/Qg
         TthOX+R+GmaF7yxmlVbEq0zWA8AzQUVwwkjVk6hWxoNlvPTlPmkI9yxmJJEkThBVYC7f
         QMYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213464; x=1796818264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ehO+7WTY1zUC/isc6D9GXDNRugnJPffnRDL7Y3Ff+JU=;
        b=iKRCmlXlmcB0u7NwvpWSp6bCtt4dhv9XTSniiYqgsQ9W046nRreasUa+RnjEt/fY3J
         xpJ766lWIXk9BuqraEFKD0nPiB0bwS9rIz42fFm56BDfi7CsuZoWsBHwwwf4WwGqCkbb
         TJ6kRjjpjRqKLGbATXJqaNF1MfuX/iHTijYHxHJFr0VoYJvGb/U4+b4gHO2rDzXjHvM7
         PpM2RdkEWAvRHBAgKwFf5vCQQcHLcOS9twTlxEbttZdx+s5gvBVVLOCR26Dz8OJWcYbX
         BUGo/iKheCIkFbU4MwDsUxYuB25UiwS1WI0oiAvzT3dXy9Se/yzDrFAKAbptm+6LOTX/
         nalw==
X-Forwarded-Encrypted: i=1; AL+hErFlL3xYK4P4jFKEcPmY1654Mv0zGsd3Tf3gzPpGP9cJN8VAev1LxlnYCdMkZhYHdGWvN2uQsq5lIsl7T+ZUHhp4@vger.kernel.org
X-Gm-Message-State: APuU4Z8xp6MheypVmTcjFPBrC/MbLq/Y4fANrI8w2rtxvMKrgjO0CP/p
	7QGmDep0ZSBmmAn4vqVHz/+2tnVV0YSZ4R2nNFCbohpZ4O+4B6UV3w7jIWKrBPkYCN8=
X-Gm-Gg: AZFdTZfrfjmPPf1QhYNtASXR2YRCO4QpIe6+6Y4SlDUwjtd0tDyuLz7E5gib7c4MgUA
	nQXbHrNkA2Yf5ql0MX7OOXuLSPogP/4LzR+EhRM9HgL1yLCGTfAj5ScAGuBsH+E85iJjvwqyOtf
	kbbDrlnLmo/ugrvmwwlPPNqE2NlxnahhFV9YNLd//HZGc7O5WFlIhGhmmf1/FCjBLZ6OXMhVmk2
	miSALbP7dzoPKRUf6WnrQ3yO5lqlciPh4sOJV7VeexxULPytUecm4AYTqGNQgCONPWVhGwNPYDg
	njf80eS9KB859Brs0e3CRGsaZzS93J7EzkiDUElY2VEg1tlLxP7aHb58kzjpKI+G3kGozQHBeDs
	SYP4lFljxypCoR2Jrj+w9iElNbH5vGLjtkAbb3ZWjJFZio+SoduVsJ9fcu5kusJjS4XZQohUjhr
	snr2hI9VI48m/r0bBTjsWuAMuYf85EgrG8msyHY22i6ZKO6Z62QUcw3hpWYk1JdWbAO4Y4BZb41
	2VeOIK8PH6g/PYO7tlCeZHClUUDaEs7GY8HMVUhtUyfCMJDes8mXy2oPCghca8nnI1FP6x7lUUi
	TOcgLLd3DhxUMSYD5i1GmXbOD94PA5sNm/TaFPzRO2CO7Kxc3pUznK9x
X-Received: by 2002:a05:7301:f02:b0:386:a3a1:6f24 with SMTP id 5a478bee46e88-386a3a17d5fmr33113630eec.24.1796213464441;
        Wed, 02 Dec 2026 04:11:04 -0800 (PST)
Received: from Desktop ([182.161.246.158])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm110542594eec.7.2026.12.02.04.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:11:03 -0800 (PST)
From: JunYoung Lee <ljyoung04@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	ljyoung04@gmail.com,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/core: Don't expose kernel page sizes to exclude_kernel events
Date: Wed,  2 Dec 2026 21:10:59 +0900
Message-ID: <20261202121059.589515-1-ljyoung04@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202104456.GH2883950@noisy.programming.kicks-ass.net>
References: <20261202104456.GH2883950@noisy.programming.kicks-ass.net>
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

On Wed, Dec 02, 2026, Peter Zijlstra wrote:
> This is a cumbersome long Changelog for what is essentially a simple
> patch.

[...]

> This is a separate issue and should therefore be a separate patch.

[...]

> I'm thinking this is doing things at the wrong level. If exclude_kernel
> then neither data->addr nor data->ip should be kernel to begin with.
> You're now randomly fixing up one consumer of that data.

Thanks. v2 filters the IP in perf_instruction_pointer(), where data->ip
is set, splits out the pmd_bad fix and has a shorter changelog:

https://lore.kernel.org/all/20261202115902.586760-1-ljyoung04@gmail.com/

The cover letter has a question about data->addr.
