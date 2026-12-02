Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170158;
	b=5e9XeroRNfFEP9FLVDVYOQ7XOSZdXKR0jSNBZa4ov8TMFn49Hi61pdrJ4g0JZMSns2zh
	 259qI+EoSlppNhikcuEd1kuLmxFPzEhKG4FHv7mlLMJeKZkyfODewPYWop3UfS1OKM6zk
	 yCEmImN8j31pcGl9r0kvC8jgsZGgKCu1QAQimNY48FcEcD6I4gQJAE6FTPTx+tCF4jAFX
	 Ym2gu8uN51jOLtHs5Vx/yFNJ+S4/dIjMWrrf7Ew9+wHQQtBncsqSqm2kKMYhHlCcV3dkZ
	 /xnKcgoORYuwgMjgHNaI1C4t9Ajwd+Eb21uPaNTrkEH3YeSt/6SPYPHdeHd9z6/SBoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=oOVLLLDRMGK7Pys2Do1BuTR/Yppgu3YWRNdnfuy0tkWvvhLs+RVjMTdwR8y1cVG+gZ0z
	 djIS2QIqeMweiBfVmtyIyruAdweV8Lhi48df7JdhXnuc7dcFyMx2rXB71Kz0iXj26p7sf
	 9iagWILi1MgolG4WqIZBdAKs3UfQGflxiWlTrF0W+jHGPIla8Lso/vfB31tOkjlOUKAas
	 EZIfTRIzfvafbjuySQsgAgYGg2itqc21IUTXVFKauIw1HJpkE3drE7OcF972/cyfVk/rt
	 raB7yOBg32uw/Vyvj4psOdDlfkI+2KbRxc8ZuoL60DPAN2b7ZPU3St0jJ+I7MrM+//g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83925606A325
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83925606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=APMG7U5t
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1788757a91.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=OlP4Gj+lL0U+pOBO0jWPpdgywrUQMXGjIWEoo1SRpaxDPm5HeH3zos5Zgp0EY+MBhT
         /Te+h9rcT+MxhwBb4H/wOK2EGHifNIWKUeP40y1f+g6BXx1mPulyTkH7BxGPu3NXEU2T
         FhDnfGMDV/V64iPheB0HY8Qat69KMH1yBQrREi4VfpzcCv3ctp6MzgJcc6qBEXbKb/vG
         EXnGTqekgfBu+So0U+DxMZsp1yeUALc9t8HjB6blGDrifPm9TPMrsIXS5fyZMpObCCOm
         CAieX42V9c6Oxl+FosPHyMF8r1EkSxv0F3eWbFi22hK6nP1fGY0MjIMLljM4f190J82K
         +cjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=gE3ByvKtpYlP2PDUhQjJYI3rrjtCUKKJCmj2auIut9U=;
        b=J6tCmUJiX/jYKF61IAxQTqGhrC5M3jPLiSM0JI0w/r+mBaJiHCw9+lS4yF2DPmixN1
         iCR6CMqWluJ8dOlhVtGr+rHDufLBxGjSgQ8CumDZoWKfzYpWiptiEv+vFAOFGqupgsFO
         kGvM6GqT0bPzUdc1Q7CDZ4y3OP4B+/OgveUAgFMhtq/hUmFAdWSlmNqmtBFXx6Yi9ZPZ
         8Lr5OISRzSaceXFcJOxdu/X9B22GwpUVDq14q15iyYUvC4EQaT0YiCeDiGiNRtYLCLWu
         Upfz/kAxVDMTTGA7kdtW29jdl0S1Ea1tZk1m9tIfKK/mStp9MQ1O0bLkBjPGVGVt8QMw
         /Ycw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=APMG7U5ttnU1ETjmeXf5nQpYW4dhpbwXi1hqYuiR/Su1c7RqVr4cjxGUiTjvJJWSQ8
         UxlsDuHB3CwwWf0clAgHqnyx1gFgEfwCEFdbXxaieehuU9kRva+mWg9baVMLyvnr4x4q
         rCul4Z35jc9SScWtVHdAzRUjpqe4AoJDFhLet/4hNrWqYQqNQKGLXjd/gmhEpbEzJgyP
         mzCV+tofcgrlqnqIxXdTFmMVPec3mhlyqhvWBKH357CGDCp4jI0qOD90yokLVScD32Km
         WZLgOJRnP6KjBoFeVptZRm6PidfJoi8AKZFMBRKwXnpyN4MMFkurkoewYZcgZX66dEcU
         WEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=hVKcM+EL8bp2O1NDx06NaHBhvJ3+KRojIRE9RZjhXkmcljKVFjsyL7JPQXizJ4eRg+
         +I742R2xOVq079ogW4wgZkbZWPimEHI2TCnBR+c6z+RW+e8Cj8+yu7OUd9cCc6Hfo0bf
         k6gXn1zoTWQ88N4RWduFDKJ573gfNx22X7/UHfcx05lNRJkXXqeligoJ0Km8SxzE6a2u
         bMV1fixmrXpu0eiyRqO2rEyl/jD7gxNHq5Y82IRC+yAEBMFrcejVAr07h4KglHY2sErT
         of7PqoEBLub6k3qXUlh/soEQPc1UKRmozNgGZOWQxZ7UsOUSr5b1CXmfQ1jkFEhMSHMF
         oC2g==
X-Forwarded-Encrypted: i=1; AL+hErE9dMWskAYr37kXy7OLkBUy0BFBWbjGXqqBuI5lkbB9Pn/dlAzfI8fzlZujp/VKmrcVjfBKEth0NJ/6gFmDUVID@vger.kernel.org
X-Gm-Message-State: APuU4Z/xjrn4HsFOMNnZsb0iWeddxHHztO13yAQEojqSuMcp7IvHW+/Y
	BJ0WAQdwjtspUCQxT0h+MnAF+z5j2UErZhpVEuFkJGpQrlAYZghg2ai3TdP5N5whMjodTOyM/dy
	QL2T5RocDjRxbmNPO2Sczp985mkSb5P9QCPDyz4Mq
X-Gm-Gg: AZFdTZd9b0qAyl9dEkOHO5U1Kb12HA+OCzdmICc0ufj0HSk04H/K23AhuVfHnyCsig6
	4FeyGszbjw7DU+23sPpwnHS8iMITLcx75PeNkmBaNfUfKjNrIb3HeqvdoDYxF6XhsQMYfAKGxiN
	90hrwL04fCL3sWs8/00rh4e34cbsmw9J/I/p8ZIWOtOiHY7/qFRHk/cb/BYyFIJXw1DxZpVjZI2
	Ro5DcAMSXF/AErSiUx7jhalHthHA6XR12dpg9LkiunP2HxYHPcpjRQRsEFaie9fwerghNGWW7S5
	TI9HqO0OsvPDFzl69o+vg0h1AYjc7dMZsi33/efWvnev9S88zu0W2rKhvjxQqg+1MP157DVieNF
	lacYr9EYKHdO/6eiByiMBLrLA/yAM7Ef9W9646gseanrD77OAC6c7HU0q0pHh/099sxdbWokeYG
	7Qrmop1rNfAz+V0w==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com
