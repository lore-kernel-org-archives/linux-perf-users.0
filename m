Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352448;
	b=KSfsyi3jZaJcfzr3mmDM1hEa1weAMNusBZolnBmGkKdvEtnYAGXy587PZlHbeHZ44Erf
	 J6h/1lx2yO9L2SQkXkrUO8k7+EhXkSV102IM6+5+DL9len2iRN/zGf2Pj/eozwQOWNKIs
	 19eLTFyHRvzW3iKEc0WCdPXjBdjOH44pJaE7dBFtKUdLJ8Zi7dhI9ihkDV+AKbw45l19D
	 kOrezfdUi0qBu7BHXE59p2fa1zQiTkFZqjno/Ja0yCt6XCJMXlMUhjbJgi8IeHBrau2w2
	 8kZViF4Mb0lQ9n3VeZeGLYVM58xCcBQaISdzqY7vkdwJF1D7dl1yToO7FzCfDfQ6eig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
	b=piHnyciFQACb0afPv3tPullTZkKEvekUawq5t8XrgAQmuke6xkKWZrlhSqNxwQDdV9B/
	 6nr1cycfiO8DVJjOo2VI3m9rf6q8PElisFNQ5ETbfSUFUlTdPzJZiPwejnriaAVmgJ2uu
	 QIkt/sa+jHiZACByMyCBpVlwlhwkPSP+VG9MoHe0eo2vdt94x99Z7BWJOTm0qBhl3BZ9t
	 kSkgak/pr9Oe/Vro71SWcAR10gls3GRYkn+YGl+NfdkVHiRBh4pLcoYrExu32rwjLP64p
	 l52yQRR+pG9iWrpDiC/PDXYNiuc2sZ+KKUyMc4Wb1oeUBm15dzfYYkLyBUunOFhPGMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+eMjNkr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36AB606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A36AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+eMjNkr
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f052ae3c86so5269865ad.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:34:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352447; cv=none;
        d=google.com; s=arc-20260327;
        b=HGu+IuTUcIm1arPp2EpjN382zCvLM0WEkyKE9QNtxufPTtJxgfAAesYu0q0jndm2Z2
         hjQ2oVgOdDPYkyJgbPFpgU35ZRLvLubD+AC0lVgMnjknRizAoFm1fTV9jch51hTMi1lA
         GBKqXpUPQupMvAQfoR9LTzl/5h6stj9pLeiayNd0HCY2PQxESlu6pJJJ+moSSrX0KUtB
         GuCCYuVVvHfnmU6uPdJdE6xUwNVGQ4hD/et41hgzP5BFZKLO5TNKkQEJIAjO/crkg4m4
         yILynkCvzmgpbXfBY0jHZhQsfSWzosEIGu7Gh5RfvPnVXy/RsjEPbg135887AVQbeBjS
         hDzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        fh=pe3P4b+432D0u9VovIkxOe5OD7gIDw59tT1K5y5Gp7M=;
        b=HNujp0/W/EXD+qEUHXqhh5M5sOvi/hOxctgDpZ2iPwgTfHUYNjdE70Kud68IQF5jqs
         4A+mU3DNvaOq0JnSMHg2MmbRuim3jO+NJH9ZCkXLD5eCfJFBf+0Arx3uX3LZ8cKpGx3h
         JjK1F8sN3w9hCF3Wx892CpIC1QBIG+p/rCFHh4rbRzdkAXY4X/3J8P1o8pdRH/rS7GcN
         UF61QBehXPEdZ4uhH/etFWDvlXiKS09ZygXJJ7gHXZa6p5A7wOuGLrN7uA/f+vxdDZZN
         u+carBuYwiDUtLMpYXsLHz6L9I8lI4lxR0q2xaXx1n3EVCy/YHW7XEcAgwMOKmh3Y5mC
         bcAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352447; x=1797957247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        b=G+eMjNkrnyAZ0ra1Vgm3PdmlZ19yrs8/6LOjyrWp2nif29Gtbz5S1l5NEERyqbEbsK
         PQRYYk96C9St54L2dq8Y7GzX7hrSyeS3q9/NMy1u+5GzhS/6TfP31tZBrDLAzExwVg/H
         ypPSnmmjlCSFAuCSea7cR50WgKtU/nD13LKLr69rE0iD+YgeugH8VZgYeKsUe3L/Xae5
         Xxgez1xre/nI5WZMG20exTBhGfBU1pWC6YXjFMf48nDb5QX60zodSPvETuA6mD+lZm11
         obf+LGcOAT1b7/1atAX5TfKivVKXDOmnYhTtrc2x7vgMSJfDlZNhN8lB3OqvUuOBv7vJ
         UTZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352447; x=1797957247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hTqIwYb0szt7nEkiRT5jGGlFYn23HNskbScPBZrXOU=;
        b=zbdBWPfOwaUL+S+f7Zlg1H6CUmQQwiUi7kBbrqq+EVxobSEMqiH7RSPWFZ4r93u+aP
         Ih/SU4oZaHQwrX/fkF/h8SFAqTiikWEOGWCrvW3H7UCLcgUAFi3CvVFhZdnJ7FMB193M
         e9MODMlg+0V2Nnoly8o+JxYR6jQ1xhYyMRcrMQ844w1jzWX8TB2kHrb/pGcc5GFSYGaZ
         Arw99sG/RZKHUOYQ5ot+yrvsKx48B3rhwVglc5ORbE3e05perW0OH0a3G+a5jidfylS7
         mfCIda+OH+cg0gt6h7uMFnoy6MtoonzCsXRBqrLR304ExkzuVsDrlNGA2XXs2i+baQWE
         xQng==
X-Forwarded-Encrypted: i=1; AL+hErFTqzVhZojJ/onJlWvXWtd32DvTiLkspaCtDukQY0kiXptABmRBbKPK+3QsfnqUNFKCS4NEQOsxB6rSmTuV/C+k@vger.kernel.org
X-Gm-Message-State: AB4q+uH1fHmMPphg03BbidKwHthqinfxWuc14Wqf6ixs70Qg9TE/9RD1
	KXFZeVUOlV92MvUae2amfAs+rm7E8xqDRO0BtWjf7n6gnPlUNXMcKbVnk9upzS8g+Qpcac2mnnl
	JpHb0lgq1f2a5U52hOrtzk5o0gMzhEDU=
X-Gm-Gg: AZFdTZcLtNugW4j2zg3hzqHaG1jD1KE48K7KgAV/rZLD9nXEtkKH0/x1+DXEl7a0Myk
	P04h1JLkKlY8aKW1YlGdL9XtE24PUjKrxenkDiKQUlJPdYeR/Kqykceu2z24kahX5r3O4xotWHa
	TShyT6vV3EmgNdDI5Pzy4MPdrQV11janLVFblw4T02e6nCNcvroBDUn31Pz3vEJvFKTc5ziof4Q
	ZTg8xrBQPBINr6J81DgyShkBsNP7SNtiHRYpP/SnPpof41VlpjWvNv+gCNC1B36RSYTgHIQWLm+
	5B8/PECKEHG45nDJa3HohgBij5EhtHvRuBooIw2V0oApyHWKFAbfkdzb/n5JWCpfG9u/YAaxsmV
	gNpP5BxRUvTkbVs3hGLT4c9QNZRcHNihnLK3wWieU6iy4FZcujwf5
X-Received: by 2002:a17:903:378b:b0:2ed:29a5:7828 with SMTP id
 d9443c01a7336-2f4a92b41demr87325005ad.11.1797352446937; Tue, 15 Dec 2026
 08:34:06 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214143216.238361-1-puranjay@kernel.org> <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
In-Reply-To: <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Tue, 15 Dec 2026 16:33:53 +0000
X-Gm-Features: Aa3M54r2cuk96o9SIpI9YovTjJfr-lITVlDoowhb5wpYHr2k6VekZ1J5bSsk6YE
Message-ID: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>, 
	Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:13=E2=80=AFPM James Clark <james.clark@linaro.org=
> wrote:
>
>
>
> On 15/12/2026 16:02, Leo Yan wrote:
> > On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
> >> BRBCR_ELx.FZP is set for every branch stack event, so the branch recor=
ds
> >> stop at the counter overflow, while the sampled IP and callchain are
> >> taken when the interrupt is taken. Branches in between make the newest
> >> branch record disagree with the callchain leaf.
> >
> >> The freeze keeps the overflow handler's branches out of the records,
> >> which only matters when EL1/EL2 branches are recorded. With only EL0
> >> recording enabled, neither the handler's branches nor the exception in=
to
> >> it and the return from it are recorded, since exception and exception
> >> return records are only enabled together with kernel branches.
> >>
> >> Set FZP only when the merged BRBCR value, which is shared by all event=
s
> >> on the CPU, enables EL1/EL2 recording.
> >
> > I agree this improves user-only profiling. The kernel is a prohibited
> > region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear=
,
> > so counting can continue after overflow. Leaving FZP clear as well lets
> > BRBE record branches up to IRQ entry from EL0, consistent with the
> > sampled IP and the FP callchain.
> >
>
> Aren't there use cases where you do want it to stop exactly when the
> overflow happens though? I thought the whole point of FZP was that there
> was less skid, unlike taking the IP from the interrupt handler.

Right, with FZP the branch records stop at the overflow, so the branch
stack has less skid than the IP. But the IP and the callchain are still
taken at the interrupt, so the sample describes two different points,
which is what llvm-profgen rejects.

>
> I'm not sure if we can remove this unconditionally. It also makes the
> results inconsistent because sometimes its set if someone else is
> running a kernel event, and sometimes not, but with no transparency
> about which version you are getting.
>
> Should we not have some kind of opt in option, which then causes other
> incompatible events to be rejected?
>

That makes sense. Intel has something similar: it clears
FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
rather than for consistency), and events with different LBR filters
can't be scheduled together.

For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
it together with kernel branches would fail at event init, since the
handler's own branches would then be recorded. An event with the bit
would not be scheduled together with branch events without it, the same
way as differing LBR filters on Intel, and a group mixing the two
would be rejected at open. Without the bit nothing changes. Does that
sound right?

> >> With FZP clear, BRBE is no longer
> >> already paused when the interrupt handler calls brbe_disable(), but th=
e
> >> ISB in the PMCR write that follows it still orders the pause before th=
e
> >> records are read, so only the comment needs updating.
> >>
> >> On a Neoverse V3AE system, with system-wide perf record -e br_retired:=
u
> >> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> >> bogus traces with the freeze, and none without it.
> >
> > A side topic, could llvm-profgen also check the callers if the leaf
> > doesn't match? This might help with kernel profiling, where FZP
> > stays set.

I think walking the callers would recover the samples where the program
made calls after the overflow, but not the ones where it returned from
the function the branch stack ends in. Kunal can say more about the
llvm-profgen side.

> >
> >> Suggested-by: Kunal Pathak <kupathak@meta.com>
> >> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> >
> > Seems it is good to add a Fixed tag, as Sashiko suggested.
> >
> >> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
> >>              }
> >>      }
> >>
> >> +    /* Freeze only if the overflow handler's branches can be recorded=
 */
> >> +    if (brbcr & BRBCR_ELx_ExBRE)
> >> +            brbcr |=3D BRBCR_ELx_FZP;
> >
> > Could we spell out why leave FZP clear for EL0-only recording?
> >
> >          /*
> >           * Set FZP when recording kernel branches to keep the overflow
> >           * handler's branches out of the buffer.
> >           *
> >           * For userspace only recording, leave FZP clear. The kernel i=
s
> >           * a prohibited region for BRBE, so recording stops on IRQ ent=
ry
> >           * from EL0. This keeps the branch history consistent with the
> >           * sampled IP.
>
> I think this doesn't get to the end conclusion:
>
> "... consistent with the sampled IP, which is taken later when the
> interrupt is handled, not when the overflow happened".
>

Will do in v2. The comment will tie FZP being clear to the new bit and
include the point that the IP is taken later, when the interrupt is
handled.
