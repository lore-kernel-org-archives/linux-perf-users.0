Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659564;
	b=T8g/QezKwCtch4Z4qN10QEiuPO5OPnrr9lp/WXFrBCYKU9Q8R0gFOg59Cpl+f3zBdO3O
	 712LwZZqy55J4PuRfnlBxoTMUKaqZPhrDuo/CZXpIE4/572FjRF8wYCqEhin6zycIKWfP
	 5idMqz1D1ji3mQjNE3GQN1E96Hko7sHaJbh98mQWQPdo2LxgkCnCEXv78xG3w5/gZ2Feh
	 JLnxpsBWBXKdPF6C8nDq0rwFFqVcT+NpLqq94foGLY9TRexxt76VxD2cJojnib5Mw/+8a
	 /sWlTKLJWHl/lmTaq0Ej1XUbG+mVKBVkF3+sy+drtch6tgv/g8O5o4kd1ihevKzurig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L4lLLvgeVr9Z+cn1hqDzlV7HUdmw6RbhXQ5zES+qymA=;
	b=hbXbKBu7AKBIMDlrzgooTjMuJZZ86/SZvChVCDbZsiiFsnOYAwAqSBkK4sftn54G/cXU
	 M0TcE4XOBtMpi9inwGBnvPgv1RXnE0N2HurQg8NXfQCAkSYn1dbeGUDIR1FX+Oz2QTg/q
	 DtZ4NXH60MG+7Z9gz74aMO9T+gkuYeCDY/tUJKP/DgB7w3U0ikQY18YSV2JY8N4J1bI8T
	 FfDMLUbCdvgy/nzjstoTBC+v23vVnJ8AkL/1O3GOvJ10hOMVSTQWKxre/nroo78y/Iixz
	 wslVggGyiFbMbrxlP4v4+5peSRT4j+kPgYycaAGkLBv1g1wIequeRuvq7UOwf62yt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btp2xIB7;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1263E606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 16:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1263E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btp2xIB7
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4ea3c5afaso23496127b3.1
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 08:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659563; x=1797264363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4lLLvgeVr9Z+cn1hqDzlV7HUdmw6RbhXQ5zES+qymA=;
        b=btp2xIB7rrLYE04IYZm9SubLvQSEK8OzQ7IMgV6IdlxRbAVcixP5P6YRtqYRF4R21n
         K93U4BAx3ZQ0sQ76jWvl4ysln5aCZ/EOe0Jjkg/Dk1GGF5jbbeeD4hA1D9s0zzJdUeSX
         Fv4G2ICBSSrKcR75mrG+8s01fCGulI7DlOIrG5soe8qHe1hZK/9OaObC1mAzw133JGHM
         Z3wmPHfM58H5jDSp/cPdHUCnH2XgbA4VG6MbvP0owauC/ZgkSPG2FWuNmIES8P+Ts0IA
         o2XNhTSIPjXysZ04Ui3rGVWYyUSahcXhIIPSNcGl48N4hR75ecJSUTjid+hdNBHVjmYV
         Tm5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659563; x=1797264363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4lLLvgeVr9Z+cn1hqDzlV7HUdmw6RbhXQ5zES+qymA=;
        b=w5oJnwDJNwRRYcsVScoFz41Wjh8nXvFZiEO6ucDd//e0Rsc8VKRPLFPzMEOVdixPIG
         7FVo9J1yjgAOyk/hEZUzrEhQklbRaQlQKsZ2Sh7J98JA8C7WzZ7h308bM/nD/lej+DHm
         WkZMZLJxCO/5B3anX1VjHaIy3tsiyIWvj6OYbe6FnmihbnUMuOFaUQE0zk3VtVnAF0Ub
         uaIcBbJHMP497pmxXww6LvGbI5CAfLfxd7PWbRs0GmZkB4btJsR78F7p78xJbK4yPRin
         xcOR0uxs1MDOYH/SSM6j7tDp+f5FxuqSrx08Suf9POSwTMRxsHMM9n0q6oM5fDSwr+Ek
         3LOQ==
X-Forwarded-Encrypted: i=1; AL+hErFvRsmjnH/XvTn8aqS08zodP0RzxHBdxZqKH2rj/rcOK5Ufsb0wXdaAzI3rDY8HYulEuRU7TxKSWHcmgI4JNvJE@vger.kernel.org
X-Gm-Message-State: AB4q+uEvXT85SEAbLWerysOhLNmrQ9rVU6n1K+rXfza+eiHBTYM4sU/i
	GMZA+AqYiDT/DbJMlE2EQBwLJ0IVFdk0a+zle2hKL3wvb7cFUuS2iRfu
X-Gm-Gg: AZFdTZcFxzqLrKJ9kQpXn7awbJ5sh1+4visnQIzB2OGTuSgq3ixZubh+Qg8HbocscfM
	rUOeMjaTytuyxg366jFtAK9x98g+PNVwAukILAUd219EAJOH2OjW/OHcWhfjW8LE1+uRETZ+qaT
	7q0jljb11sr7TnZJCCEJ7DufMv7nAhaT1UDT7NHSFKLKC0ncuCAsOhQ9D0scZ1qfdjbm/F8LK53
	GwZ4cnWaMy3rUIFU5Nll3O/Yd7TYBozqfJx13EGOHImtsX3VeEVPhwZj7MJ6CEEpVGvowgZb7hj
	v1mzDqCRc0pCc6spKDbOS5CRYwTu8mUAq2YEcvn9C92dwnEeNfs4yvMHj25SwxcmQt+tIxmxZ04
	/fhLqAaO99VIZoB7KjQsKhFb2HnQZlm+1Yjyxjt7jww+r+mOEk3ru0iAZdwWgaQp50MRJazZ+PP
	9khQJK6cz23usldrFvhk16cSIYPHaCGQbSw0cKKn0N0ucZs0qoGE+NpFz8VxU8FDk0AF70igjEH
	sWhg/bgOkQbhI+45/FA5SauJbvlcBHz5s9zvQhJBaigy7ccDWGBD2ANknYDxupx5N6wYJYj4kpG
	qmV5R36m610fyCsclnWioM2U8LTVylUSNMY21g2fJ3qbD6q+Fj9++R3DVwx1y29TYF+GqkqLO4J
	VcnXNX0LuG3qIPkDDn5Ez8NXBSCXeU2yyw3eZid9r54O5X2U0S3AmR7jBVw1seJwS
X-Received: by 2002:a05:690c:9c01:b0:8b4:da1a:8f6f with SMTP id 00721157ae682-8b660d36a0fmr39385117b3.39.1796659562905;
        Mon, 07 Dec 2026 08:06:02 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df72e0sm47078407b3.38.2026.12.07.08.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:02 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: arnaldo.melo@gmail.com
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com,
	wusamuel@google.com,
	james.clark@linaro.org,
	adrian.hunter@intel.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf python: Accept events larger than union perf_event
Date: Mon,  7 Dec 2026 16:06:00 +0000
Message-ID: <20261207160600.1481471-1-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com>
References: <20261018074528.974953-1-lalitmaganti@gmail.com> <CAG2KctqPvou3A_EGiov9yZJrCWMmoEX-k4-Or-RGj_Cxdtc7Fg@mail.gmail.com> <CAP-5=fX6aqHuaV5c+Kfk5iY7SWgXKu+kWX+ReQ4agqkHg89tUA@mail.gmail.com> <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com>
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

On Mon, Nov 9, 2026 at 8:02 PM Arnaldo Melo <arnaldo.melo@gmail.com> wrote:
> I'll pick it for v7.4,

Hi Arnaldo,

Gentle ping on this one: I don't see it in perf-tools or perf-tools-next
yet.

Thanks,
Lalit
