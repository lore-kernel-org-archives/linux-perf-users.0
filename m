Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004836;
	b=y9/C7N+JKNY0xZT0rC0fVio4D7W20fwb0V0KB6E/KXuWaMV7PG4E25K5wrH5t9hU+Cie
	 4XYjS5MxYGHW7ngaDjv6RzMjj9hL2zO4bj8aiqeqddpn/DQNmOGKNz4gVJgM8czSU5dXV
	 +qeEMJBHNhpgRax30eUhXihvhjWZIRvW05CynnqzLXxD7XiuhETotTPHdmY20rh/9ZHuf
	 249gQBlIFFkuMcbSLOMT8xoM16isvA7sGjvWH01q//cWPEcTQ+aAcQNUjxqX1mJo03wTe
	 UJbVK6KEI7w+fZdEzG2m7wTK5pce+zXG4gR16dxympdvbMMHgJRBKUJ2E8lWvEgDfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sfx6ibhiQn9H41ZJ+rHLUaLvzw68UVLJSv9R+/BnR7Q=;
	b=1MLzn+1uhz/f0z5Tvcmunl6y8hCCqgB4SVJlLT4TWYHAtlLr1Ti7WGmpGuncUJMubRL5
	 NtRTyF4zYykT+K9PfBniJbd4Hj18O2Gzz/IM5IZ1ToARpZf5ZAoVoNEFQJA1YuPCpKsq1
	 vlHaFpf4Fn4GygGHNtmbxXfXSCWXY00TWd2uERzT5S4N2uXnUn2e8irHDli628kvgP73+
	 PXfoWrMegbJeH44sGoG3MAKGGlRhfzrVG5ogLt5Q7oUK6CyXOUK3RTAOY3JG6J7gDu1sS
	 2s0w1Et61A0FD8LhsGdsVAxdKZfT24J+Q/xc00XdyyO1Kn7bTGyrr3T1LsQgbopnAkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xXkBpXqr;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92A2606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 16:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xXkBpXqr
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1565867a12.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 08:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797004834; x=1797609634; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sfx6ibhiQn9H41ZJ+rHLUaLvzw68UVLJSv9R+/BnR7Q=;
        b=xXkBpXqrLVfwIReYnP9RZdegmk9A0CzZMO5PPgUpNUdkIiie7iRCSIiE5y1Pq2dH/5
         4YVQznjnfPeimt3U9NXSpgJGS7mbwdXmZ4oOudj8lKsYWwywg43eYfH/JVDmb7QIntMn
         TFrribgSTFC0JUWgyE1zbVq/H8W5+f5h2xcBelpuY6OCK7YB1+fkwv7OnUuu4OoN9MeZ
         e+5nbVbzyz1s85pDaPgTcmZoAXQ0jwfgqa/wvCrfksoy68sSKYhsZ7S/iLISM4cqunzP
         WWgpNYMgx5VuAIdri3MNXpBWFHrmxNvGyfSd2koLguWF15i4556Ie0bOEp72hznRiXzc
         2r9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004834; x=1797609634;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sfx6ibhiQn9H41ZJ+rHLUaLvzw68UVLJSv9R+/BnR7Q=;
        b=ERUjbF3HIwewxdlQLhm88X27TarfcMesLYICu3w69kcE3XMb3EJ5QVSmzDWg9vpAis
         ykdHIrLyaUjBSrHlFv0wfSHiXVBYypDDP4FBRRmHyj8Yd/089RivWfjcMn2HG90Pyp4X
         8tHIffBO5bcabBghrebMjpUg10yA1PyB0NfikuQlQmZ3vRp9ozzMDYanTNAwaOfq4BNx
         t/xYeTVhsIijqhKUHhqw3n++TTdPEYz3nF0OKa2p2Yt5ThLfBHpc/loE1VeCteqwHqPv
         RpOsQGKyLPOgDgu5I3HWx3MgtNbFk0UGQg/7BsYi7TzMe/0tDAV7EdkppcHQEXL6nnVo
         mTjw==
X-Forwarded-Encrypted: i=1; AL+hErHU7bt3mTKJ7KewjhSOqplyDslP9S4PItzFmb55GqnWiODHJZ9r8az1Jqy06kJ6Scx1WnRUjlEeeYiDmGzBBadN@vger.kernel.org
X-Gm-Message-State: AB4q+uEVL6jrJjBWKGk8jhfOFlL2NWNm/Wncjsmmk8nESkRGSTC7LOwd
	IJ0tJgmP1nboIWDvi1+mEsqjhleXo8UmtjH4tzeIEepuLxLNsxWaeCHoO3KGkg0rLvE=
X-Gm-Gg: AZFdTZeX1Ic18fgV+4mT7fC7PkNLGw/TvP9sN96Lj+e6TdtfQ75BHdYJmlIhLyAIHvM
	fxxxAoctnN4kGfLykaBZXr7k4XVJ6ZUgiUBSM5r5zRYywRjC5hnZf8QCHNOjFRMj6uvDCSgBM92
	jQSBpyqZeVp14aJJPETvUzrMeD3eyMfUWIkUfCRYygkg5fx3KDFapD45XODSe+NEOdI1mZc3X0S
	mhYTyLm9Nsrjb8ncgZiZUuBqKJa+n75Xg4xgQXCg2s33vJ3NwGEpjSR+vWH+0J3yO4FfC08/ilH
	q0Wc6oa3Lsj13VyyrunrKPiJPe23l+JzqRJYTPAM3VcxbmEt6H2zXCNAETp8tL07ncOuhwT44mI
	T+X0byA3yynRzr/IQ9z+NZNFTnRzg/DVi3/hn/CQ6GP4tKUF99jauqE8zqdoYZtyQYDT2OR9RJH
	tKU9hAfrirbK9//ajWYWZiRxGPQHNW+DKrASqDDz2om1u85F2p740AuHkG0ZClvBWGFxqRZS++6
	EUOcggjlHjR3cvVe6LRJafAhWs2DaAAst1h+nIWLSF88dMYI9fo/4dTaS7sknkWmzUnQMnYloDO
	ZOlmfuer0y5KsVRx0+pvivtgAau7sLduPeeHu/VvJgRzNK1yfpO3mg9B
X-Received: by 2002:a05:6402:e8b:b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6c16b92ca97mr1868625a12.20.1797004833541;
        Fri, 11 Dec 2026 08:00:33 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c25c05712bsm345044a12.12.2026.12.11.08.00.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:00:33 -0800 (PST)
Message-ID: <b0db4f25-20bd-4dc8-a94d-d166b2c46485@linaro.org>
Date: Fri, 11 Dec 2026 16:00:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/1] perf doc: Only warn about missing man page tools
 when installing
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Clark Williams
 <williams@redhat.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, Arnaldo Carvalho de Melo <acme@redhat.com>
References: <20261210212206.41116-1-acme@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261210212206.41116-1-acme@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 21:22, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> try-install-man expands $(DO_INSTALL_MAN) in its prerequisite list, and
> the "Please install asciidoc xmlto" warning is that expansion, so every
> make that reads Documentation/Makefile prints it, 'make clean' included.
> Twice, since the included doc.dep makes make re-execute itself.
> 
> Move the warning to a recipe, so it's only printed when try-install-man
> is actually built.
> 
> Fixes: 31f6be65e08d2cbb ("tools/perf: Fix double/triple-build of the feature detection logic during 'make install' et al")
> Cc: Ingo Molnar <mingo@kernel.org>
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
> ---
>   tools/perf/Documentation/Makefile | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Documentation/Makefile b/tools/perf/Documentation/Makefile
> index 4407b106d9772b32..58eec097324287fd 100644
> --- a/tools/perf/Documentation/Makefile
> +++ b/tools/perf/Documentation/Makefile
> @@ -202,13 +202,19 @@ do-install-man: man
>   install-man: check-man-tools man do-install-man
>   
>   ifdef missing_tools
> -  DO_INSTALL_MAN = $(warning Please install $(missing_tools) to have the man pages installed)
> +  DO_INSTALL_MAN = warn-missing-man-tools
>   else
>     DO_INSTALL_MAN = do-install-man
>   endif
>   
>   try-install-man: $(DO_INSTALL_MAN)
>   
> +# A recipe, not an expanded prerequisite, so that a build that does not
> +# install the man pages, 'make clean' included, doesn't print this.
> +.PHONY: warn-missing-man-tools
> +warn-missing-man-tools:
> +	$(warning Please install $(missing_tools) to have the man pages installed)
> +
>   install-info: info
>   	$(call QUIET_INSTALL, Documentation-info) \
>   		$(INSTALL) -d -m 755 $(DESTDIR)$(infodir); \

Reviewed-by: James Clark <james.clark@linaro.org>

