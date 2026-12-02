Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=HrX2ET6oJ+BCT4yr13bPb6x46shVxrJaG2JzHR25jCTlawpyDGfHSZdi51SvHazk7LR9
	 Fgiz66K3Lf9K/6WC+f2et62bS3n1MAiIZ39EYwLD+n7ix6KLNS8sDH7kx+12T8NsgY7dS
	 noKEl2H7WYQOyUIexM6C04iQXIBRNhwZuq13zQJleq0X0UB7l4ODQKtysXg+4uvHB0fAp
	 SS406XZdo46HIvDFr31iKASheAoAV/4JijLsZhgJn9hzDbEoNrJdR8cnCSIGgkkam0CJu
	 OYbh6asoSel9JFTJR6TEwISDyPgfMmwFpfUuwbZNE22GjAlKfYr7pPpWgXqNIsx21ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=5ghK913IOEz1+bMY+ahEL055vaZm/S2IocZ0pfqHhS5RKREUoAk/rU9xBtdjUAcPYPBP
	 DENOp8rIqovs66Zflcc8qjSHGi2iereHHpqq7d8AgBcV/0X8Xf1Kx0uMqEUjPEWOuywQC
	 kk/G7VUGQxiJm1wpfdH1bOu4lM7+ihUViYefWYJcv1XKCSAYf63X2Aa+vfh6vpYsXOQ04
	 tD9cOGZXmxxVuHctcFMC1wcpyo+q7CYH4Zl5aHF3s4oHME6kEh5DZlC72qNazcrJz1KCZ
	 GkR/hW2MK/hGE6SNhwesH2dxAGG2o39GWXMsyHcO3oDuOGxR6CCl/tSsQgF0x6bJtOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CDF606A32C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51bf011392so1000882966b.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=olZDMTjOUTHqMQut6ZmERU1nBfUCPI5Ks0bv2fKDVWe0yxXCwpdDa8AK0e9tfvwNnZ
         5Fxddt8UbSHkAe7/4NjL3m3xuEXc3irD4GSt+mbkgt9Q60is92yBwQlT/qW+PFYhtEPC
         CWrp81fxj/OHFCC2f2iroIhvZKgVFsAq7w5JY2Iyvwxm5Sy7mN8kh3EqzCF4Ijivz9F2
         rw4PZIk5dnJIJ8Aui1EFPegm+2dxBaCPbkUnHzDJPQPSzQDnmJ/WvrW+W5stFtDB9apZ
         XcQvBJcssGS+/cVys3fnJxJf6ICk7HDN4CnMrEMP783W3lpcmrtVGPFvqfTOZONjDLMq
         f8wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=92TPndbKZxoifd2mKs0M/1KQRkQZSy0vGmjioWPgszw=;
        b=FwAUNzSOLBjwCX7mgf+9n+GSVRk5Bl8/fZdE08GVd7EC5m18Rw2O/Qa0JSbv70iikX
         9RTFzxGUmbfXBx2/hZqx/rosb76ZSK3V8kInP4Hax2x8sBhdSqOyw+c+24QGvwlraY36
         8mPrQfAx2SyXVoBLCBArRs8I3POX+fBH7JmgYM8bcFJNJAfiNfWGWBzA1DMAd3//sQ3E
         r0p/5ElTvibfgB3DjKSfMJl7X/0hZR7WHnTszTIdr3KrQS+qFGUZ/GTkF3dbYksk2m90
         NNqLrcTZIjLxC/TNSewRH5XIj7AgSfvU8DF6IyD5LI0uwDs3z48ptsQswRquKoYoyz2U
         Y/ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=UJvtGAZCVfzFq4mumfIf2qHfsoE7zQps6jkMOQkuFjmcMDBlKnKPeBFL5cTuj252vN
         yS1bn0sIqzeVkrTCsh48IO/YswA1DgQ4WwU4MC8kGVvcUINvWSbywFv0iCCk2d3uPVax
         ZOF0kf9gTMUu2HzvwCf7N/WrJ6YvSYWsUwudDipbctsSqJAClwHtp7jGVEYvRGMRuiF8
         VzvBSSg5cbJ8NblJnRlKbyqGUyC/ywWzR9SXGG6dNBStDiPJPO63i+xZoZ210JNryuLB
         Ak7cvOpiQVKedwY+8LTwaoR+VmSfIv66JxglzgwWfFWEVHu/7fmE+9C0KtRFqggUezTL
         D/HQ==
X-Forwarded-Encrypted: i=1; AL+hErEEMnqkdpKpxKv9ou1D0S6bjPSjekVsffosHQQTk3KKT0Kmxa9ioZDRmVQeRK0BNehOrzpI80X3xyrkU6s5FuJt@vger.kernel.org
X-Gm-Message-State: APuU4Z/2laLWnKptR3bm4YYdqi0PYijkOSvzUtQARUFJiuLpoSFh8V9B
	/Oxb9x92wXsyL72Cmy+IkI8rATqilJJ9Scp5nk8cxJc2Ll1NvhZQhTsCNL8qbE9WeWKvsKQS/CL
	EZIeTqygXjrDxvMHnD3p3FCrN2JRVYuGDiQfmK5Mk
X-Gm-Gg: AZFdTZcr1yHRoyec6fFP94YkVv1vYXBTMNnkYl1pQdJWKa8zATvJHSXF5ThV5DAjpGQ
	HlCQKKIpJY+iHDddPtCbWVwcwFGsjqL7PbhgHOP4Vdqe7/C+FJgHzs/4yJYK02l3WHf2MlXG/OB
	K7vQQNcA9IjLOPReGpNr0gVpakW+t0+Rxs4yFDD80DDLRoY6jzL8HMYt/C5j6w000BFboihOf10
	6TJNsmSHnkAzOLiZP1PipCI43XrLyQb6KD6ijy+E+GSrlKssxFvBJG7VVg51sFv4rq/Scj6a1+U
	4Fez+DS4/LAuZ0dIfnVKGv/Ki+4Mc19vPEPBsv3IKZAl5X+Xiy1IWF5mIiTvgkq4VF/zY2Cn5T+
	LPEzQoYUyYynLA+o6eOf8tZYmJ8WlIJEKLZwZvKR+gUfzxy+iDCqOvIujDHe/9gBUWhaRxBcDj9
	OOg2V6D79u04say/9m8xclizQzFMhIJ2CGE8iSVoOcy3AWlZqUi0aIRExGwgPjjQTLHwly9SZKq
	D6T5T0JcYhdcpe7ZX+mhPYZj8+aRg==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
