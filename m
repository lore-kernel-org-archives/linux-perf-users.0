Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761675;
	b=G4tKUpa6AiXQb6u4flvT2WEirZOhJFPevm6lkyo5EU+gM17y/SnguEnZuvg7lC9kHuDu
	 8NVu36qE4faeCNy+L+F04LCbdDsvvqE0iY9WpCQd4+CKOvRcVb0IRicWndsrUa9dMALAl
	 Hylp2I77DP4oNJMepIH2lk6nD+1LZmJTM24F65egYz7tvUFgqe2XiBl6TwWuPxyfrGIjL
	 x5blt4LssaBFNB4xZhrSvBekfQSvz0hfbjafawWnjO9vL4InrxuTZ27ifnToyD/HVCVfj
	 Bd7CkCa+Z/9lrfxSs6ZrhUQ+wJv0wqLy1bcPjUcimktZOmkC4FrXfykxxYtmZLcYBwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
	b=Qsfni0pwWWHX86RaZ8+GtyKXctxLi4eeTaiZ3gMo78/UP0XAwwJSlTe6T9G/GOt7heg2
	 S5/1zg8oG0Q7uS4gmr3uaoPhLwfCiMSgSQulkNfDbaiJJrcrASq9pKQeFG+YOIqZa5mxn
	 Y0UFsF5BEaNZckX9WTNkv4EHfmEDQZcfYtIMmxPcwpNCKZeHJ9yR84OCRNDRx3f56gm8k
	 UKqpPrzjhG5lEIcFceltmjeDd/PZHtUuoqBFwylGrmUnLsAqGScCGW+cfW+dbz3/RkeZA
	 vUg9E4By0N/xSY2fH1TEUsEq+3V577yY8+DlalGAAMU4rgu6uNjxyWlDeiEtAhvevOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b="TV15imM/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1C6606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=TV15imM/
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67be9601f31so190061d50.3
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:27:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761674; cv=none;
        d=google.com; s=arc-20260327;
        b=S7x01IOQb+GFqZeGcDzOoDosUE/u6whi3huxWDRrrvHRVIPatWeMG1MQYv4dVU/Ce1
         yUWu6r4GyJ89N6xE5dX0iuj1xtMBbUIP6YtkNaUI+baDEuElBd/tSbrco4u/t06VGXkY
         YP/J6dG+lX94h/lqYggGXG/Caywv74iSmmUNGS7oxnEz6bjg3TqMtDMYfZU7brSmnh6+
         RFdUAPaTHaeYIC9dnPuBVZMp93Q8fi4a+DseuXLBGXCs8GZSNx5iR52PIjy6N5+oiK+L
         0ZQFjJRMyqD+U+FJDELVgmWV1urJiPtx7ZIhxFNNL76omeVqUIF55rn2RCunavz2g+j2
         PnAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
        fh=VJhiip+D47FYzRU8AuVJxzl6ObWEjcorbsYohS5ttxk=;
        b=lHLr9Zz5Yhl7maBdTTLFytVZHmd6wzhqLH7iCP2Vwg5qg/Egw4UzuaHEwnyxHyxpLx
         VkkrgMFQ8amK69zt+VoqYwdsmMylgMClMQVr7har5ooM7KnESabB7jrRLb2r9FpW6tWU
         0iZ197sxmPrHBeiPRGKtx1s2WgPjvjUsTBv8WxU4K6JmVUIhSuidkX0ekxCW3XF9H6dD
         alk+6c/YnS1FAR/90SyW8KoctWc2329i12LN5CALOl7l6R5lqggjA8Ql+06RhZWAcU68
         LFziOeY8SlzhwPJHdD6OKMcRgEhzNozf9KDyfbwhMUMdrdp0VJ+2y3JFjVrc8M6XRWWM
         P7wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761674; x=1797366474; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
        b=TV15imM/ndTN7aTo8cD/XQBX8OqNSFklLaaTlFbQr9/52wt6Uq+sA6icEiUkhMJ5fJ
         vh1B3yPSv1dVCJ3HJSMaR4R9MdY12tcKtReq/DYZPJCYfnptqHs9DBdJ1BPOYGr3RmqF
         OjbQ6aeaAoErwWOcGcuax2KNlpL1HHBixKb0E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761674; x=1797366474;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1bl9ZpcsQGGiqP1M4bV2U6RVtvCXlAEoadnzkd3XTXo=;
        b=TyfFveD44E6uFnoXMEo3QdWXeUUgJRS1NrvA/2Z12v+mg4I0I02HQw2rxqpOE7ICXM
         5SJva5DVUb6RqHwwTHzQiPFT64pMLMa4i6q0JrOjVgsoq9VY08sF0/d64/pGQIXwNQB1
         tSY9+hALdPZaSUwHHyzNYwBbPMIPGxpb4CMKqdyV0VuMeBVJ/fCHlTX/m4/VJMqGtk4X
         lcJUTxCfx9ZXddypu7LNk748sbiZ+N1YDfrjcHQX9WV222yFznKOcLdHx98Bz3m1OM+m
         b0jDDRAHI2hTyvIuXUiG7c4iTzgY0WwpZNYZ3lC9+Jt9CPBXm7bpPM26fcjoSD0J3Ixi
         tW5w==
X-Forwarded-Encrypted: i=1; AL+hErGFytAizG4s+z0ZaV4Iy6G/ZkXhiqZHT6+qlQyyGOs0Rj0a1adwRjq1Ll2zQ2kVACuMykNcqcFpFmSFh/YhHtip@vger.kernel.org
X-Gm-Message-State: AB4q+uEq6JzpYoPRcoSpB6+Hnw0AeDPOT+6jg4mH84MwMw8lJuFvLwMg
	wCQCzxM6o2qvZOwBBcHLr9ZV1THpglGJh5plzir5M6wG4d8oh8R8cI31dw4WF8pDkGKc1S8UzkD
	pYHG2Q0gG4BZPucsXMPPrk3fEK/jDn2FcxMfPyYz9Qg==
X-Gm-Gg: AZFdTZcKg3MNBJNLrKrf39dV1wkH3TwSFUgh3ykYa9kCoQvVtN0kPgS0Y8ZcaC3kftR
	BXdBYbXIhV1B9cWc51Z5548s8JXb2bnL+AhdRJpPG7Pv5D1WVJk6fjnS5K7x3WneOhSuI84UZHX
	gJDBJ9tnCXvaYq02vqeKUbMLJy/BzsEC1ojtvR0Z0qbnzW83yFrSpu2wluc7Sf66KfEDRHaH94w
	zTqRdRqvaSPYyb8pNnjfrZpvFw4vqYojowAvYxPuvoj2id2zU9gV6O8Fa4AG4eftTDxZIU2q6E3
	wl3QsbP2RSf1tN1Z2loWJAC288bGxURXfwnn4R7a0dybRZWDU4ETqOeJhBreFWUzB7nSsJzl4Yu
	2cHXEhraOf6+E1NCh9t3jJ34AvN0bn6yS1RR6ugZRgk8xsA1/LumNiemDIRX3zZnBQtfUaQ==
X-Received: by 2002:a05:690e:4810:b0:67e:cb84:2eed with SMTP id
 956f58d0204a3-6802db03592mr52674d50.109.1796761674017; Tue, 08 Dec 2026
 12:27:54 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-19-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-19-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:27:37 -0800
X-Gm-Features: Aa3M54rsiMcleDjfDa9bdiME0rzGJTfUK4d_DuA5SqsNPku4v0n-yQ4uqoH99XQ
Message-ID: <CA+w=M=Qj=J7PR4mw=t0w5VKofNxC0nDEuxgk9ZPQSQUs=Y3KVA@mail.gmail.com>
Subject: Re: [PATCH v1 18/21] perf dso: Add lazy_lock for lazy symbol loading
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> Add dso->lazy_lock to serialize lazy symbol name loading separately from
> dso__lock(dso).  This allows dso__load_symbol_names() to be called
> without holding dso__lock(dso) or symbols->lock, avoiding lock-order
> inversions when reading symbol names via the DSO data cache (which
> acquires dso__data_open_lock -> dso__lock(dso)).

I checked the new lock orders: lazy_lock -> dso__lock(dso) and
lazy_lock -> dso__data_open_lock -> dso__lock(dso). I couldn't find
a path that takes lazy_lock with dso__lock(dso) or symbols->lock held.

dso__named_symbols() copies the symbol pointer array before dropping
the locks, so the name reads don't hold symbols->lock. If that malloc()
fails, the pending names become "[unknown]". Seems fine for an
allocation failure.

Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>
