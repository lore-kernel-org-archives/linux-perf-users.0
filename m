Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796159918;
	b=3OpCL+xSWDB4Wt/GyoPEV/RlEdzvosBib+tLE5O6mA5Mkj89uJJ+tn44b2Uf4lbQoeRp
	 332ZGM8/GzFDGECgYjnYUUU8SrsVzu582NpAohusauSFH1hf/XhNeN3sZyQBVal7mWWEi
	 ENhBdFIGX2aJCE1YJgPgKIbS/8ybAUO9lFvvgI/pJwzPyWKhnNorI/FUvIMY6rP1FMm5G
	 QnzzmrLzVZs3F2gx3YyZgUCHY0Ong/zbt8DPXSigkvIWtMMnt2SNoqbsFbtE4oMbaKCPI
	 fF3iCPozn5GMKVE7c7D5FvqIL+bqeNC9DP5Z3BldTW2AbfdcFb47y4pf0tF69uWhXyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
	b=zLhhrHWt1WZO8C1Tr81a2yE+O0AMcYivUx80ATL47FkKWprxfK9U82zUUl79m2/zxxGA
	 6R6jpIHydPDnw4cpxancXQV45klgr9JClLePDl/6xbIX1DO7O73Qvke4SKh2K9cSKKMqP
	 A7ZwUTw3L8VoJ+bpQNAfMKihUWHrtDNGOMMRmj5qh7VVr4qvNwarBIrw9uqogtUHq8VzB
	 JRQEZ6K3GvApNwS+edvfOuO7YIz4unWH2/Gy86cqGvS234UR+jywxujKNHRfIeDcul+6U
	 IwShV71je0h0oNgtTbjnoaLQWJARs/Wz8LD8oWMl+j3XPrKT5J2JTrqrRP0ohrplujA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGkn3hzH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CA7606A325
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 21:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55CA7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGkn3hzH
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91c847584b8so127254836d6.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 13:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796159917; cv=none;
        d=google.com; s=arc-20260327;
        b=FaxAUmuKyJzcqfHbiRBPf0Zgd9cCiweizJMTGI6fnk7RBD3R+l+YAz1lUW48EtTpkz
         w/z53AHG7jRcMY2E6+uLOfqhnfnl0FsMMuyCddpS92BI6zP6ddtXSIulkEEQSkw1nsQD
         3P3X9nuCSBLtrUP0lFX/5LieyqsX1EYQOvEcQMtyjsmBsGWfLTkfy/7j4PDwBSJr2Uam
         vmTdTaihJlo2k8cDIQ+qb335NOx300aGmlyBaQ90mRJOSBlgoxc9kwUBQ7DTED/CsaNt
         D1DzpWhnHItBVGhxktzuP6R2/i6riAr316fChEPofaBof224T3Xe6fLYyEYGy7AVAuvn
         wqFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        fh=MqqYOGWJkcJOqFLYMMqmdPJTQf0TCIfnJyTQMHFOwUs=;
        b=f4Nw8LnTxIVDko1E//a1BQ6PZUcxlJCl/trmH3LHnUW3ImejEfwUp0gvVuNk4hwT2h
         Y/qQoSsmrXAfAeTDKQNjn0fO8oqbrhkSZoYPNKXjRzD2peRILNy0lb5IY8syH8qTjFaU
         cR/42QO75ERSOh+hsugJOQlJ05btVNLCDJiEiIWwUWbqBJQDUiL5gIxWpylTE/Eh8bF/
         edQQrbMjvXUfraePr6+WGBMDXs9h/WiTvu1pnPECIBUo0UqAFxxacjaEpTZ8rjPG8itU
         lRQxIOpR9AXgaZg0YwcRXmQv1EelncmpFpD1VGhapzC4+mw9Q2zUU/vY6qoqLRkUX7p1
         9FAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796159917; x=1796764717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        b=tGkn3hzHIxAdO45ZTufmak0DvKMGj2PvFpa88m4llKDC4AsNJL6uYYZzgDSOK9OoqP
         aRtQlrh/PWEuckNjGwW/koMIBzAjvJUHboIqIW2wj87wHo5ZLFYcPCTriyrAAC7VLjX/
         dSgZEcczHtOGFdDMPsTRX5R1q1NhrCeohOOtGRQrd7LACJe/d35n3Mjnjw+RCqQ9y0sM
         Ds0zIxVzy4MDS4lhs3QVD+CVEVGAQl+/tKtwzsINwFgZew4RHjBAf6jU7qDOYm3/4aTD
         n9ifLM0yukvbip0bEtADppoK48Yhc2bEwdamzJKhbBsL/47bx0kq+4L4xRXawBApYkAT
         rhLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796159917; x=1796764717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rB2IQspTu8n5HFh8WHwY5CJ/lSWyI21zQRM45TxIP+s=;
        b=tjT4Hz+kMzzuSPlYz1op+eyEVyOco15piwlYkQjvhxzNqcmT2QcqPAaSve9YGbLMN8
         RRKp3TEAmE4E36yATJ20aqAkCXLdJbR6BPSITW8X9q/ep7WU1ycz5p3z8vxTthL6GsD/
         S807ZGfwDNfv8wAsqyAXVVaa4zbynbj2uRCMdBhSWQtw7TYei6Z7DmrQcEC79sNdCqMC
         ammPowfRWluvgyS7xXphQdRXIJT8bbbvX5zdfS3T9mnIk63xFhvgNWO/Ea4U9W9UR2kx
         vpmiMOyXT42sT0gEn6LpFiIztj8+aVqh9hjlDBMwHFRdC7z57MumYtAsSMHikOPK8HZO
         7HtQ==
X-Forwarded-Encrypted: i=1; AL+hErENHUpgnI0Q/xfwyuWpcEDuEwHuee/pC5ugdcX+fPulUTg1iV4/HuP7pEXFuEmaAL7BKAMC517tvgEUTjaj/pf/@vger.kernel.org
X-Gm-Message-State: APuU4Z8pDvVQzdrfGW3KNCH8Ny/EqNnEbCQ7/Q501U7vU6UAiSSr/OvI
	mrG2B4DvBf74TF4cS9kpHe2VAn86rwoWIuMXpIcAczVB1CDH0HrnIw1NWFkvxiT9jSk3096PAWz
	E3nMt39pnrHZ0avK+jzSoha0tmBtCMkA=
X-Gm-Gg: AZFdTZdfe+aNPM/G33de8XzOKDpHULuNd64wQLn8Zi4bJAK6VUiAdM20IsIccMg+r5W
	F8qLtYzb7kT56zK/77JcTHZ5VVcDJ4cWnq/5AOx3KCot3q0F2IMP23GSR32JpUcCYvv4JXkmku1
	fbX2r53mVi8jMZbYwbxqjLPPKu3UmysQbkbeiLcqA3VeyDYoWlh71Ma8Q/yk2I2/wg4+5qTNF6k
	ZdQx/V4VJdA93/7MjGsVCb+YRhnk5DaCmyLRuEVggcXB0gnDxmjFaHeMxE4PSYbrUjGKyED8hW1
	6qD0+mKJfQ7Z/nRAQ1kqDbwFzIdsy1nCWasEOflaR7mIFZxdeCaK7Rqk46BHGFvHwcA8AgVYdhb
	4tHvGlyYt7kZxRVwxWEllDk2XJ2G57vjpYRnVtKck/Q2G6Jh0zHptnaKEqLV89t28rHx2kcjGnn
	4MRK7QPZK4jhha
X-Received: by 2002:a05:6214:2683:b0:921:9ff4:40e3 with SMTP id
 6a1803df08f44-9219ff443c8mr211287516d6.0.1796159917260; Tue, 01 Dec 2026
 13:18:37 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130122035.1586780-1-dwindsor@gmail.com> <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
In-Reply-To: <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
From: David Windsor <dwindsor@gmail.com>
Date: Tue, 1 Dec 2026 16:18:25 -0500
X-Gm-Features: Aa3M54rGAUpoMuAsR5FJK206L1vFRcegYMEsRi4c4Z2OQ0M4H0dxbS_ph7tq8Yg
Message-ID: <CAEXv5_gS16oSL0BquDyqDe_5kQ=Ypav6URh3mNCAdnzBNf_BsQ@mail.gmail.com>
Subject: Re: [PATCH] uprobes/x86: Recognize user ENDBR64 without kernel IBT
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: peterz@infradead.org, oleg@redhat.com, mhiramat@kernel.org, x86@kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, andrii@kernel.org, jolsa@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:40=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
>
> would anything break if is_endbr() detect endb64 instruction even if
> !HAS_KERNEL_IBT?
>

Shouldn't break anything, AFAICT. Reason I went this way is that if we
update is_endbr(), we'd be doing the check unnecessarily for kprobes,
fprobes and JIT, which will never contain endbr64 if !HAS_KERNEL_IBT.
uprobe case is the only one that can possibly have CFI landing pad
here when !HAS_KERNEL_IBT.

Also is_endbr() checks for poison and endbr32, neither of which are
valid for userspace.

That said, if folks want it in is_endbr(), happy to respin it that way,
