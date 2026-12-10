Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934574;
	b=Z3WP0VFVRy9hSFAP7BwGZtdnMCeJxbhktDJkiicoSKtnU9OoXv4EmWPinSZT3kyIiotR
	 wAh7Xm7Na0bJ6QsJOH71NsWynJLfxe2ulCs8MC/PRGChgOHk6Ahe0hqe8x8vFkCS18kLC
	 JRi23vSDKqjkH5rpM5nzo9Wo+5udV1eJbYH0mlZ/f0xWA1kglGgvkNw2xPIFOwQyKGomZ
	 Sdbfrl0HSY8Htqk0gioYCKnIwpaFvYgV1YLox8gjTDQz8fRULLVcPbcWio0AWkARcZQ53
	 h72XwI8EpZrTo6SG6rI2jnlYuzQg6Q6Q/9PFEl6uDBKb9qLJhY70AkoTvEB/ZSPx+hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
	b=ZinrvAzz6x0RP/oenDrqn0+YzygADWeSDY7O/ppnm89M+x+FfPELdgAq7UIbC50/avIe
	 gfMtqmmA3yw+w4J+xlP+qlEsDkLsEDvZRkcjbkfxifX3giObeQqM6PupVcy36GaHzEiSi
	 APEDG17w1+ly5Kc1YGIFOlUoDf13lws+c89ZdhObDlPhq7xNhaxytpGhZfWYSma4GdMbc
	 KZOCOr6bgD1CY43OH0wnJPr/IKCFXvqO7bpLLdWYAtulwPhdW69Ss+MRQXS9Ys8XTb/Qx
	 EGXMz2cF4TkG61Fikp+0+smtVpptUb+9IMSbLpx16RMAJ7SDcWS3nUCljpruWBs6P4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=aiLSBBhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F427606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 20:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F427606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=aiLSBBhM
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-679a2b5fe87so182824d50.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 12:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796934573; cv=none;
        d=google.com; s=arc-20260327;
        b=B1I/M5relLXcQVtHRKLN+Ew4XLbFa+tBaQQZfOo/3mM0+lBSGlXoNEPIka4tEsPKix
         LjiXqp+Zu7B+VngLV1/VSI4MfCn2/f/cKb/xT/HNMiSAbiMLXb+5hR60lWKw2jXg2AOU
         8Q34uGS0EIxkAs1u9c7/QycXsHXR0u+IFYjLf2jOwFjqVYFtgPVMCu0i7JH/bUV9dVC+
         CbnSVeSJTzQDgrG93SnvrFtV+Mqew8oxkXgOY/xp1YPlqfCL5zUP0HB/d+rE42WBATJK
         Lpvv0Qe/FOLSvjCpaIgYT/bq0YFhuEV/demkxyrdv4+BtGU0k7XG3FmzweAE0OtH0lyw
         8NUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
        fh=atLmWUBvbsStHFaKGosk+pgW+FGnup6gbT8+AH6eyp4=;
        b=lmOJcufddFBoK7TfBSHPblThrbP6gMn2s6c+veTW1/vX+3UWTHwy41PEr/juJDfvj8
         2b99IFsb3oW/HOsjXDD4n6sbZHxrhBkPqMW5KgOi9tnpjao+tZoMthOivPhMLQQOMzRE
         cKHZG8yrN/lpbFDAf+3NfOz5oz9185e13PI8Zydi+PpGAoG7ZuZBmjcjSxjYbfn2sHYk
         uWOZNG9SP3s9uUsvA1ehKCnENxWUYZRskeFV/guiGqm+NVeQr989OOV7GxZanoWnUzLO
         tHuHOGJppR+Y2qUvHsrJayCSWwZQ3TRDodGOme96JXWV//+KnfQ+A+mVcol+lbZikNFB
         BFwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796934573; x=1797539373; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
        b=aiLSBBhMFjuKWAHeX+aGzF7ARpnWrFMBkJPyO32S7tO5P94gbMGvZY8S3KjdbK3Yz2
         XbM3cREEt/z/H4YPs+dlDhwjuahkJAMl6y9WejOnoq9t342D34DrIl9CNzuOuncFAue9
         FlFnlaIIyaDyAEcfPXenMwJYsIWtXcTKE1pZs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934573; x=1797539373;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iQ/BK5i3o3lYHcMJQjfk4Ll3/i0zxvQIHANQ53uiJlI=;
        b=q8xdcvNanki5VMv6Jn9zauWoQSH+1LH4omt8zInPOMRZfbS+zM56Y2SvJG6c7bJm1h
         O95Tp62kQyEtlaa82yxBI46BKJ4OUhMtIftmbW9H+slivxWmwanGNv++YBe33iCzFKw8
         /szlMNYU5m8HrV2KX7CfffDEuO971BoAAi+ZZCosRvdjJz9tEgsrELnlMh+yF2dM8cGa
         h9A1uPyluoNdJhWEPqJ6yaXI7FPvaY/oDeDD0K6nQUoRBrSeZ2dfeAXB7SIBWQp5z3/k
         V+EZxHt2GBNiE1XUXB/H9Pth3FV5HCj6iHWROLp1JLTDbahPLYAzRrtyXrj1az/BSkts
         E22Q==
X-Forwarded-Encrypted: i=1; AL+hErHnGceCavFqo8j/fD7+uHK7ciBx66HCAqtwaJf4o0ECp0iESFb1tLQEZJB8w6Ooo4u75ePEJKv1Kh6ZBHMqNDMu@vger.kernel.org
X-Gm-Message-State: APuU4Z8np29BNwFRhojo1A+6ND+6VpkNJzcH1HSmFDhYKs7SE7aLoT9K
	gI9WmXOj/62elf0rFmTf0Z9kYLI/SRrvMYH4lmDJ6zCVIM8OV/EXWOMGSiBKD96Xvt4N5/D+ukz
	Zwv6VsfSwfaccEs3pzkfpjK7ozWC8ZZWkBc11nj8Tqw==
X-Gm-Gg: AZFdTZd2a8ABgGt1FS/h2mf+3CFlfhHfiQaUmK5QfXhNiflNqFaKpMmasty6q6AnuGE
	TTDCWNmS8VWN6DOnhTtayWCEbFv45d3Rk9p+Kp8QXZxr9ufbu6VSSYEQATFbhmTwBTOtQbZjdSU
	n331lrvJpKxa1Js7g2vj0JJCfyuM3ajPJTXSp5Pbk/eUk6k+YCekEFYEVCFgegpaZGuFQSmKc8q
	1SWEiIS+p1zbu8nOoHvbwYiq+Bari34my+EBPLkRaXpHgTSMIelMYP7RVj/LOy3unIvtaxHCb7L
	6STJZ5c7Z6clHglzQxeYgQCRjU9TDI3vNCtaDc9Acx/5F56MuAT2OXEICqHWgCi6bPRvzdBGQkq
	2x7QpgG4grCYzWxXzIKxMMkfj46uWDYTLMfn3wut0M5voEYWfadITZk4+n3XLj5OKUm1AXg==
X-Received: by 2002:a05:690e:4087:b0:67d:c7c7:f904 with SMTP id
 956f58d0204a3-6804fe6b6b7mr279526d50.14.1796934572178; Thu, 10 Dec 2026
 12:29:32 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210074926.84472-1-namhyung@kernel.org> <20261210074926.84472-27-namhyung@kernel.org>
In-Reply-To: <20261210074926.84472-27-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Thu, 10 Dec 2026 12:29:15 -0800
X-Gm-Features: Aa3M54ohhPJRQAjZVs_mY6xcmlP_i1kPBaQiPL0q4CHQUc-QKgCaHDrwun8t2hA
Message-ID: <CA+w=M=TitQhoz2CfbtUwb6NB4JQwt46FAKHNYXP2wvKUWwBO8A@mail.gmail.com>
Subject: Re: [PATCH v2 26/26] perf test: Add lazy symbol DSO data cache test
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> Add test__symbol_lazy_cache() to verify that lazy symbol loading caches
> the symtab_type fd, reopens it cleanly after dso__data_close(), serves
> cached pages even after truncating the backing file, and frees the
> symtab_type page cache (while keeping the fd open) when
> dso__named_symbols() runs.

Thanks for switching to truncate(). Name 2 can now only come from the
cached page, and reading the same offset again after
dso__named_symbols() checks the free from 25/26 too. It passed 40 runs
under ASan here.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
