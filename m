Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765799;
	b=azV84R4HFmqK+PIPbwOBnNpv7H37vpZqYCpOvgAbxs6arK895vLhy34IqiwOTjHEqMlh
	 pE7veAb0Gh6+nfT1losU/0GYEQK3oF9YkwWkpSoCWwdea8TW/OyFnAruZ7HUbYQcRV2QH
	 XaJU1PB2u/+2UegwpSLTtcHCgMtNVa60v7oRIoOsxeul5NCLZwwCt8MYTXjBu99lGg6qh
	 i3b1ZhyrVX1V8E/eLW4rBD2Ig2LmjI6SMdC7Qasc+YnxHyTxeQGCTVK7XX6ojA/VW9K6M
	 YpcXQ9Up0Nr5xHiFRlVy+RHHs0AxW1B8QDUTgCPjAgFkUdCFgurryA3YYCG0GubjlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=drsMd73E6aQeqPq94lspMUF1xD3KUJQ3n23AgM415E0=;
	b=TuN8ZkHT38QM/CtaYXAhDEBVtJJ1sCbL1Qem9bkq/Xe1WkNJKRRrGU0Cv/v+tdQbmlbI
	 KcUVmFeFeMQYd8G7bczWSf6G4kHxlumWlO4JSh77zgOF+IL82pZTUkrACVM1x2vmQyoCO
	 d1dNnsBnSarIIKRmi+D0761Rw8jt+hEcJBwHSSx7gqo7a6379DphJyn+M+oH1avmA5jI/
	 HrPLaMrIJs/X5cyWI5VFM4F2d1sLUfivNCktr5Kj7SWlAOvbwitAu70tWr7eM7joiEMAj
	 XwJeKEh9izHAshfZauvPamb8AI4rWPXU2dl+HgQmbE6sJlUjjCGI42bRlpdcjd8678A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gyxpoh5P;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A982B606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A982B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gyxpoh5P
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so428129eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765798; x=1797370598; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drsMd73E6aQeqPq94lspMUF1xD3KUJQ3n23AgM415E0=;
        b=gyxpoh5PXpSyH/sfkGq/vhTmx+vXBEGc7/0VLJL7C2tM1dJYraxLRXRKYBkdkqSviO
         5sgJc35QeAbAgIgcGH1HK4Szj59SxI5+BkhgWlwoC9QOh83roVQ8Txj8ZP4mI0Ys4hBJ
         Eoq6wK/+JxWk+kVxVnMeEYPpoMFDrFKYcx/6fPmJ7CNVREe7SqwPg2Id1j7O5z8G61xe
         /k1ubACBGZ7Q1jQawLQLCMEtb9EwmKsTpy/GRPakdoQfCtzCcOWqi12+CuMGPWSWGR9d
         uwnNGMf8ZUwsMjiTnXUyga3uGO1GOIEjVoNa/4wLA3ixvJkk+4Ee6SsAvRqgvzI8tK//
         beuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765798; x=1797370598;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drsMd73E6aQeqPq94lspMUF1xD3KUJQ3n23AgM415E0=;
        b=NC7My2IpYxTx10GiVga/7koU8mToAKHh1fGS6ws6LJW3uSBuKmDhpvM8LBqVAVHTVC
         p9abHzlRB2nKdNWWvcz1hHZYv2VsO9dTcxZAVdZRYtv9TiUoRGk1GvzfEVZLV5IpJO8m
         MJD24bDYTxz/WGaUuHGQNQwy7RAbLLG/KfQLHc+IzWtFV0z6oSv47rwJ+23Hp166VeWP
         s2ZRuEEqPUh6bAfkC4dZkuTJPxxCMaPh6JVu5a3UaxWOY70KlHEefDl6IBRkIKu8JgxL
         tGZ3g3XXcE4hYzWttDPT2fiXVTtkfJtDdTGkER1b2bY2jgFDfUHE4xJrASHPobOPTBgx
         UWKQ==
X-Forwarded-Encrypted: i=1; AL+hErGgX/GnRCYjk6Z8je/9d6yK25We3q9Ve2MP5At8FH8hvpZUT6RBygcMZ1ff5vE0aHj42w77FPwPdJqht2CLuMKS@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZWImWw9Ht4okhqu7NRW6H+Rphn66oCfzzQFmNDrO/tNX/HG4M
	WW1HPljiuhENAE6ikRo7Y8k9maG14veQv9nZwArxPpqulErgFcTEGBsYLG0lZS+zYGs4xIzyOTa
	R/EJ1gv8uRw==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:42cf:20b0:1a8:4997:65f6
 with SMTP id a92af1059eb24-1b5fe890c48mr354138c88.20.1796765797452; Tue, 08
 Dec 2026 13:36:37 -0800 (PST)
Date: Tue,  8 Dec 2026 13:36:26 -0800
In-Reply-To: <CA+w=M=Q0k8srO8UV=gdr9Y89ASEU3gbC9AOGoLJfDLKRp7cgoA@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com> <20261206190053.3584-2-irogers@google.com>
 <CA+w=M=Q0k8srO8UV=gdr9Y89ASEU3gbC9AOGoLJfDLKRp7cgoA@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208213629.2271047-1-irogers@google.com>
Subject: Re: [PATCH v12 01/12] perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()
From: Ian Rogers <irogers@google.com>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 9:01 AM Alireza Haghdoost <haghdoost@uber.com> wrote:
>
> The code change looks fine, but I don't think any case mentioned in the commit
> message can happen today.
>
> The only caller is map__for_each_symbol_by_name(). It first calls
> map__find_symbol_by_name_idx(), which calls dso__find_symbol_by_name()
> and loads all the lazy names.
>
> Freeing symbols_by_name doesn't unload the names. dso__shrink() only
> drops the symbol table when nothing else holds a reference to the DSO.
> The loop holds the map, which in turn holds a reference to the DSO.
>
> If you respin, it might be clearer to describe the change as being for
> consistency with dso__find_symbol_by_name() and dso__sort_by_name().
> Either way:
>
> Reviewed-by: Alireza Haghdoost <haghdoost@uber.com>

Good catch -- you're right that map__for_each_symbol_by_name() always
resolves lazy names beforehand via map__find_symbol_by_name_idx() while
holding the map's reference on the DSO. I've updated the commit message for
v13 to frame this as consistency with dso__find_symbol_by_name() and
dso__sort_by_name(), and picked up your Reviewed-by.

Thanks,
Ian
