Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797537355;
	b=sk1Jr6YCguLSeMdVrrnkShjGjAjFZx1YHiDcDZheJ9rDowUBwksARgOrdvZX2cV9zdM6
	 Z7utFMZWvlU1MyuemFQ+VYr39uXHp/7DAWfr068yXDQCWHRxRli6UwcJ8jbEovhBf27fO
	 Kt3WCfSJG8Z2c7shZ5+i05vRtbvOvnGgiYthNRFPSYgRMC3anL+p7E05qXBfOno8N0yjY
	 P/ufHbMq5NGgyNVZMZyYU/ymgiWMQO5jgMxKMNIN0NXODRp0ojt0sDL9ZTPTBAVhF2l2s
	 aHrSqPwlsjFANhcJpZxVAfqrun5lLHJf7q37ljhc4IosqX7IvvPJIuvr0QxqMse9O5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
	b=tXvQ25mIynQ6UXF/UOjK8Au+h2ScNTnQelaY+znyoH1DQ0fOVMTTGFkxK24QdQtAeonn
	 SDPuJvOfFAWqEh56eQQ77bIprPR2RJB+XZmRvCfU84Ifb4+VS081VSISqSGr8wDUjN+JN
	 2snTU+Uz6O1ReD7OjoPHGBaW/xPdx58eJmxF5CAmLktH1ezHxULaXUS3QeCcenNApKqez
	 wA0XWVwM+Vrxq8DAaMLgAq8Aq2QvY4a48yq7AR+lufYYpv2SCuoAcgoGJ2tYRixPVuV8R
	 S3xt40nLc0u94JM6wHlag/5r3RiHOdjwydHKcl/6DtF3GF+y9CajmfqQkFpJjTxI6Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t8lQ/wOa";
	arc=fail smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D677606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 19:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D677606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8lQ/wOa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so9555245e9.0
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 11:55:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537354; cv=none;
        d=google.com; s=arc-20260327;
        b=sYLt3MwdOghT4H3riijNz3UvxjvorSRGkaKcB6tx8nx3WnsXsOq5xVpbd+Ar7IP84+
         34TWf6WlyUOCeyAXPHk3G/xPg8idNMaLvC4DNmYOEr+6fhOV6vkn30XupcoHNCJUtwWc
         aIDe2bG2ev8JokmO7MPmPYVKM7rkBAoZ+G6IDNU7C8kNKWUjCXbBvYRTaK1QEM5cj1W4
         UTGuoSVLWQa2/bJNy3B5sIP2cUkp4FCXPO+273ZHr9I4UJAnLFaumIfPcGFuF3gCv4Yj
         iG6LSI5LV5/lmdzyA1VOuIMn1RFAzwlRdo0TNOKNRt4vjthgWMLDgPsqV5LEUqvpZuoE
         ZIzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        fh=C6V+j89kYmX6mdgsSUAFsXhZS10KIZftKZcIH1mBvlQ=;
        b=mDLvHZ3m8uXmgpcYdJEIFyVjGitu32rCncJWV1eFPEyLUH9J5SX6q/AM+1tKMnwgNR
         UW0OoniEOB7LQ7O2S5lgpVLxtxgthjXacNXfGGBYSza1RE9Wd2gETtOk6qhr/c/4lYcR
         NgSQlvEg1zwCn05O2OW4SqaCj0GYTi8HfWYa0e8b5JFdPEDoeQ8z7SBDP5uDoTnTVlFU
         Rgkbqye/71MUqprG2bc3truztL1uEmedyNG6nY76f1ITtH1gsR1ZLQIGVZ3kDr0mpYxp
         syRya45PGwXylIz1v9b3ZmaDBvv4SX3c4wdJkMdT1P9GqCokQ4B92YB14AcFb8gK9WRu
         zwxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537354; x=1798142154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=t8lQ/wOa6A3uRD1Uq1ef/PDm/e0rLK9TOGmt99DhNLK7EwOZqdfeyesNHi4+P0nKe8
         1+Bg/zxavthEcg8JT3FpFGXScJCU16I6da44ZX3/uvRq3t/uEX446r3iza1LoPydEfV6
         gPUuchSRLo7xUbbtH8bv4SpA0h/rGRAKXDme3qBV7Y+XWSZu4EyV6aDeBS3YTl4jBXBY
         7c7wJPiQWfSxb2yoERbno50VE7Wlbwu2fksEeXEOkn9YJw1x8x7o9q82w4ooaX7gD9j7
         IFtYih8lxdwmDERYCmE1QzOsmJOBkW/thzc8joIyvRdAAUba5gFaMprAXLDWu4znNbhK
         I0vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537354; x=1798142154;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4gog31MshX1Jn4V2TxzrKhp/PBV/etFQqMtEgc8MM+Q=;
        b=d+DMYZUYfRVT62S8OFYwL2XSzN7EJHPwAvjzoP8UixGK6i3l4CCWcFSEMQNBJi1Ssp
         kDOkB5V9/NoOKxklYbP9iHfxwFkVvmbYOdzXvo0ku4BNkOVRXcCJQzlxTu90Af37s5N4
         lANIlZqXwf4Tku0UT84ZPnw2yVMlQ2sC/1GCi9MuUYDajRfD6RjqzgKoTlRqefo1EA1P
         95VdeKBrlDScm9v5GqPH7GKCYrEJhUoAHbABXK+AA3guOGbeGqxXxL625Grss2so0CFu
         goIV0b5Uc0AsL9dggMIedd+DNRR3s5ELkoMDiWO2Km3A6Y+rakklVmKGpoC/MYXeovuO
         OehQ==
X-Forwarded-Encrypted: i=1; AL+hErFz9Er1+IktwMedN7RJlZ3JPVfmNKjsks7PvsqIuQ4QO4QeZETI8sa54qaYCrXxTfhTP7Zhl2apkTkXcy+fOIr/@vger.kernel.org
X-Gm-Message-State: AB4q+uFa2fxK/UJnUFtanqAdBXVhoSbmPHEEut7Pz4MOJTChOZgEJr7V
	PrQfXRx8uuQZinHRBJ02Z21cX//wcMZUgJ3I5p1prTIr94wxt0lES26DRZz3RMWyrWwfIK2NWBt
	HkN3p5IZGzPm2qiBwK9AZH1ohjOztSnY=
X-Gm-Gg: AZFdTZfF5L7EmpxRzXX25TFwoQnwwcn58jmsLcP113kbf7RPiUegMKCDIlE01VbccVa
	1uptjNcLEObkZfw67PKSNgnEDjPES3MNrGEEfxLMqX3reDdUN5KdeaFw2jRCucMDUJtaMKaLPxJ
	OtuZQgqEUJpJrxxH9O31FO3JhXd44czKuFccxKUIs/f9k3v1uJRonG5FeVQX6xVCwsZ1bVdx64X
	uOeketiHA0mqU5Vo0+7Z43gpnIkSkQBNYsseE7kbYjQmnKorctXCapSzQ1O2SOpiY4wiFCXH1DJ
	ZP7s+cboy6ACJBh6JHeao7U8QewpLgFEs/1zeS55f8KcPJa15gjoXOErMHvhWF8lGa6FRqSlAzy
	3EZ59w36BA1TMwuyocszQJxvaM/spPqICy9tQ8B9lrH06WOpdmWdL9PpRjAqbQkZPa7pUqt6B/n
	C2GX8ObOLhe54I8eSKNLiNcRTIitsNQFjCKN62sGE=
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr54811875e9.25.1797537353657; Thu, 17 Dec 2026
 11:55:53 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221644.79-1-ndokutovich@gmail.com>
In-Reply-To: <20261215221644.79-1-ndokutovich@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Thu, 17 Dec 2026 11:55:42 -0800
X-Gm-Features: Aa3M54r5yBS3X85RRJkf6I-0-2Zw0IwQIYHxfaIed3v0QX8A-VIEb789nvpN9ks
Message-ID: <CAEf4BzZ+Nf-p_5rJnU0zTFh6WwpWao-yG9pghiHE5yVX=2NfHw@mail.gmail.com>
Subject: Re: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Andrii Nakryiko <andrii@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:16=E2=80=AFPM Nikolai Dokutovich
<ndokutovich@gmail.com> wrote:
>
> find_active_uprobe_speculative() computes the probed file offset as:
>
>     offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
>              (bp_vaddr - vma->vm_start);
>
> The shift is performed in unsigned long before the cast to loff_t.  On
> 32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
> lose their upper bits.  The speculative lookup then searches for a uprobe
> at the truncated offset: if a uprobe exists there in the same inode,
> handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
> consumer, and emulates or single-steps the wrong saved instruction from
> uprobe->arch instead of delivering SIGTRAP (or handling a real high-offse=
t
> uprobe).  If no uprobe exists at the truncated offset, a real high-offset
> uprobe misses the speculative path and falls back to mmap_read_lock().
>
> Use vaddr_to_offset(), which casts the page offset to loff_t before
> shifting and matches find_active_uprobe_rcu().
>
> Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=3Dy: a uprob=
e
> is registered at file offset 0 (on a nop instruction), the file is mapped
> at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
> Before the fix the offset-0 trace event fires and the int3 is skipped
> (child exits 42); after the fix no event fires and the child is killed by
> SIGTRAP.
>
> Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-u=
probe resolution")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> Cc: stable@vger.kernel.org
> ---
>  kernel/events/uprobes.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>

LGTM, I assume it will go through Ingo's tree?

Acked-by: Andrii Nakryiko <andrii@kernel.org>


> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 747c680b1f6e..5c089c3fc660 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculativ=
e(unsigned long bp_vaddr)
>         if (!vm_file)
>                 return NULL;
>
> -       offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> -               (bp_vaddr - vma->vm_start);
> +       offset =3D vaddr_to_offset(vma, bp_vaddr);
>         uprobe =3D find_uprobe_rcu(vm_file->f_inode, offset);
>         if (!uprobe)
>                 return NULL;
> --
> 2.43.0
>
>
