Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217956;
	b=IHFHEcySyIkoC/HhotevQN/ZFXLamDAJaNc8VA2PIvT0S+FFVER4Oj84VKbPg7fc5aRB
	 q584ndLYRTi6k5Wi066Y7oJ2P1x0o1efbQOV2cVMzvA5HzNRl+phsAL+O0e1ZBiHCKjND
	 37VFxmeOQUyjshoc4eIGbtreXkk0jkejsnwvQJamM38KQRivyNdm9/0ckFG+9GJzQz2da
	 i8Grlsc/74Xgd6XVqCoZzwiT56U95uydnixa/8iK4G0WB8GlIKdBS89+LsJEzFQBPDgSw
	 cv5hXsC2EpBid7loRQ2ulCuQorJHmBAqACp3oDPXNxxcm5nhFqL4+pSRxXvjd2D503Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217956;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LGDokg0asZMYS6Q6oSOB7Sks+iTE8ZtIw2tIFz/4hMU=;
	b=HuVUTfXFk0lJxGsCSW4GbAssnWOFuliO9rAGCx9lFBLtH25BUkyaLQF2hleCBevCQPyP
	 7cJr3S4zwuQPhF/f/YkAaLton/tu/zfT5XDzNMC+NWOc5t//1ntwVARiLXI7219tLL5y0
	 Pw4Qqj5iqLpmFlYe5zD4V9LPAV/UmauTsIP4AGuSFTU0ONrfV5FcUuKme0itEqsPN1cwE
	 LFgCTjz6+yrmtMi1w1WeC9Z7bK+RLl44ojXyk73M0Xt4WqNWjlHdu2LG1b9xE8KILRapj
	 rOkQ6Nqf+jNEeUIgFGra6k4/Q1i1U7zPofsTAOozBo2b4sgfj6v6X9sdwbtwRctcE6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es9Suq+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665B1606A31A;
	Wed,  2 Dec 2026 13:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Es9Suq+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F9D1F00896;
	Wed,  2 Dec 2026 13:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796217956;
	bh=LGDokg0asZMYS6Q6oSOB7Sks+iTE8ZtIw2tIFz/4hMU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Es9Suq+xxr4pc/dRIAdlbnEigELk1BaoXKDWB5QYXAsY0S51WKkeYRIplmNyyuPiZ
	 ia144sC8jdFkUrnJ49cuWxLgkSuWqhgKvHQMdrB/LxOmuuT8NjOj0+CkKevEKlispb
	 i2HDkh2CXd2gYG0BD4FieLZFOJiHs+hAhXGp8URGUtg55S/ZM/uCU1HeothgEG7VYs
	 EQu7uwSY1Vcs/iVvvY7A1C+uXANBvUnkEMDsKm47QIuWFgm7Tplp+e3qZMuQ6ImgZu
	 QyFoqBXjcpZiaWXpNFBGZ4Dt9PzsgAtbeBLp2enJ5ry8ZBEWnwR0+nigfuQbZ7P5eg
	 o4H1c8+hGqK+A==
Date: Wed, 2 Dec 2026 14:25:49 +0100
From: Christian Brauner <brauner@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-perf-users@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	adrian.hunter@intel.com, alexander.shishkin@linux.intel.com, dapeng1.mi@linux.intel.com
Subject: Re: [PATCH 1/2] perf: look up address filter files without
 ctx->mutex held
Message-ID: <20261202-halstuch-zwischen-besten-79ca1ec092c9@brauner>
References: <20261126-work-exec-update_lock-leftovers-v1-0-1024b26792bc@kernel.org>
 <20261126-work-exec-update_lock-leftovers-v1-1-1024b26792bc@kernel.org>
 <20261126152414.GH49833@noisy.programming.kicks-ass.net>
 <20261126-gedruckt-gastarbeiter-vorsorgen-5fea7cea1877@brauner>
 <20261126-erlogen-bedrucken-dementieren-5de5e5460481@brauner>
 <20261127081303.GN49833@noisy.programming.kicks-ass.net>
 <20261127091852.GD83911@noisy.programming.kicks-ass.net>
 <20261127-tonlage-pilze-demolieren-5948f82f401c@brauner>
 <20261127115745.GA2883950@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127115745.GA2883950@noisy.programming.kicks-ass.net>

On Fri, Nov 27, 2026 at 12:57:45PM +0100, Peter Zijlstra wrote:
> > I think we should do an O_PATH open of the target file and then you
> > call:
> > 
> > file = filp_open(filename, O_PATH | O_REGULAR, 0)
> > 
> > if (file_check_backing(file, FMODE_PATH, 0))
> > 	return -EINVAL;
> 
> We must close file, or does it have __free(file) on or something?

Yes, there's a cleanup class for this.

> > We had a whole bug class where various subsystems that used backing
> > files just allowed arbitrary files to be used.
> 
> This seems fine to me and can go in independent of this locking stuff.

Ok, I haven't heard anything from Adrian. I'll wait a little and then go
ahead.
