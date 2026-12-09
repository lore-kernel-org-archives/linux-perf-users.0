Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799407;
	b=UbuQ7zlF75p7CAcVW2OKhi/AMaiFd/EGxtvofkaofrjnsyDt/VVuNwYTNw6YHJNnZ5HO
	 bMe7azyaXpjEMHrMlgAwQ41df3w70ybN/5pzjE1jZDmHP+6wd62+yCujfr6PjM/F2swoL
	 KdXMUi57GSEF/b5I+ZPKB9oQseyeSCkoIDIr0JdtGI5If1UgJ4DesDWEvKKXuiT5ERQiO
	 Uinkq2E5UcXVO56Uan//Wt5dOPLU7nyUzE2W1AKMtNMbcx8qlUgj+j6nYnvs/OgcLxRKw
	 Wz521AmLAsDVd+PjVrNOHU91+C4MS6mVNi1G3bb/fpVWPg6gAcxjI6ABYGUquKRyHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A9MOKrOirb9nx/VkJ5AXkQzW5yyOcjPcGvkzeFNs80c=;
	b=QU6GsaSUK5aeo1/7ixTQu03cn7L9Nz+SCAr4EodD0J2V/FSw1+NLHy+tUaPOzDuf6s91
	 0y5x7XXiC9+Gk+L+3wzwj7GEJNlHKFGMevx3meNxBh3yUWdmbLO0z3EwlC+IgGxqKOAQU
	 CnRomy5aQzfSWmU5xCchsixgE8OfXHzN05GhIhj1fOkgexw6nQ7U79rJamcO6VzEQUc99
	 BAM+sd7cVKrOy3iZWDZeg6+bGx98zgSukv56gnnEyK2apWtT0FLE2Br8tbHKAtMLmwVMQ
	 R7fCLpxwOVeE9wRxPOs2+JQLZBaR6nGZlaOLJ2kqOhm9Ay+M/SD9zRGYQjduT9VXwcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxW6aQSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E677F606A330;
	Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JxW6aQSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3321C1F0092B;
	Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799406;
	bh=A9MOKrOirb9nx/VkJ5AXkQzW5yyOcjPcGvkzeFNs80c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JxW6aQSnXjOV6nayx7L+aOBUpd/6/hXSy66BZCKyOSINMKnVTiYLGZUHN7V8zrpCt
	 jO1OzIUeAiIJtOm5n2xx+JPP2++iErhmgt4CMVRNRzsAa+DxeWFO3ZuFgPe0MRYaS9
	 cfpGtVLBMGhUMd+1p43imGJLRDzmjqCjuvNE2RwNjxK3M/l/vmPHQuIk+c6tHOgkXk
	 nWZOgoLJ5ppU3jst6mkzczczIjJfA7kqRw1xb3nBcVcauFOMQPxJXOK8q5IzSgI/XA
	 1BlScs4ZJYnW5VyFhTc+YJmbe0E+HQPGt9Bb9q2qPmCb3iME8yyF5mmojpgCGV8EHG
	 iRW0Pz0GU0wbQ==
Date: Tue, 8 Dec 2026 22:56:44 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: arnaldo.melo@gmail.com, acme@kernel.org, irogers@google.com,
	wusamuel@google.com, james.clark@linaro.org,
	adrian.hunter@intel.com, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf python: Accept events larger than union perf_event
Message-ID: <axj7rCbPtqy-lafh@google.com>
References: <20261018074528.974953-1-lalitmaganti@gmail.com>
 <CAG2KctqPvou3A_EGiov9yZJrCWMmoEX-k4-Or-RGj_Cxdtc7Fg@mail.gmail.com>
 <CAP-5=fX6aqHuaV5c+Kfk5iY7SWgXKu+kWX+ReQ4agqkHg89tUA@mail.gmail.com>
 <BCA0C66E-7AF5-4368-AAE3-FB96B09712A6@gmail.com>
 <20261207160600.1481471-1-lalitmaganti@gmail.com>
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
In-Reply-To: <20261207160600.1481471-1-lalitmaganti@gmail.com>

Hello,

On Mon, Dec 07, 2026 at 04:06:00PM +0000, Lalit Maganti wrote:
> On Mon, Nov 9, 2026 at 8:02 PM Arnaldo Melo <arnaldo.melo@gmail.com> wrote:
> > I'll pick it for v7.4,
> 
> Hi Arnaldo,
> 
> Gentle ping on this one: I don't see it in perf-tools or perf-tools-next
> yet.

I can pick it up to perf-tools-next then.

Thanks,
Namhyung

