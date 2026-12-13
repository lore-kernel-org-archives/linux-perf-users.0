Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198743;
	b=o8ZL/yBy8O7kqbK5mMO0VByRzFsbzBWOS/p8QbKWU8TOc/YkFocIm+Amu5KU7uM8zzLe
	 EzocbRdoj12awliZAMruf+0w+WpxqUH5BcBq1XeMe8NHiK2l931ke7SoadvhhOexi430L
	 93qZBVdp1fM4Jx8S12hN6C1RTqm09+E8S3TgGOL7GyF9b1Q1Jmdtjb8IsoST2uoiBMwIp
	 DpaqgdzQ7Z1WUpL/dWQzKEsz/qMRYHRSZEngMaxG1WoSjLdWKEE56nSmqE/CUk3cd07/u
	 YoSJTVu85bXOnOeUsqDC88P8MXC9ZYT5jmzEpiIWwmGj70x8yCXVwFtkZejh54ZBTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198743;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ACZGlFVhKxCHVHI3k/9aAHN0bx1Lu2ROuvBsclK/qv8=;
	b=HuG3GgVrq3mI1Wguc9/ycGOqdKTqYwsEW/nnpD1I6V9PGnP1JyyWVGufjsN/SWV9B2XD
	 wUBCgzvGhTIeOuNc9SN71herDfzLnb48SqJt9TxdKlO4VI3zs74hPBcXmf59u3aIAHnHM
	 gs0SNr+juKd9tt18iMvBWosSB0EFw9dXIUWhSaDLTTTl4VzAhWwf6yoSrXXN6Yn9rDwZn
	 J/vsWki9pYIL9F9xQ7mOcQqRz7WPqq34wNtKD7y72KSSZr012NI8uuqvl1wb/xk0WMXXa
	 wydkHJUEG21nu7SdRN1tipjZ3zi0k5iSe97xJvFaJIJC1uGX025oOyIHRaryg83tIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoT3pXhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17156606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoT3pXhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3D241F00936;
	Sun, 13 Dec 2026 21:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198742;
	bh=ACZGlFVhKxCHVHI3k/9aAHN0bx1Lu2ROuvBsclK/qv8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QoT3pXhRXI8UsR3HdlqeP9BkgQq61bvzCA+8dppTTCLi0CiSMjQ63w+CqTGZQPvHz
	 fzTdzPRRizkZkgElatQloEFUcM13ma4rgsn9wvTBdA72FUz2UhlZlQhsiK9AXxRFan
	 l82jgU0viR0LunQm6RmIbs57zl7yh3N4vL0i0tlAxAnwDcNOIVALgDmZm0tkwM4qDQ
	 5I/7OusZQM9mGSPHw3qg9uaB9q3Gr2M/CCrrptGNLqhoUSv2HdKp/Y8Vz2nCr/51g7
	 ouucRTVkGnYP9LSw8vyk7oaXrWEiuF18A0gxZWCzBH66kJVd6vz2ho/b2tGzuUs91j
	 Yjr/Ahe7zYIzg==
Date: Sun, 13 Dec 2026 13:52:21 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Andi Kleen <andi@firstfloor.org>
Cc: Andi Kleen <ak@linux.intel.com>, acme@kernel.org,
	linux-perf-users@vger.kernel.org, Andi Kleen <ak@kernel.org>
Subject: Re: [PATCH v1] perf record: Don't request a callchain for user-only
 LBR call graphs
Message-ID: <ax8TlZAjO-c7XyGK@google.com>
References: <20261211045449.2690082-1-ak@linux.intel.com>
 <axzGOgABGIPfk1-H@google.com>
 <085c7198f7ca632b49f853cebf43a1c2@firstfloor.org>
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
In-Reply-To: <085c7198f7ca632b49f853cebf43a1c2@firstfloor.org>

On Fri, Dec 11, 2026 at 09:25:00PM -0800, Andi Kleen wrote:
> On 2026-12-11 19:57, Namhyung Kim wrote:
> 
> > 
> > How about using --no-user-callchains to disable it explicitly?  For
> > user-only BRANCH_STACK events, it can turn off the SAMPLE_CALLCHAIN.
> > For normal events including kernels, it can exclude user callchains.
> 
> What's the advantage of requiring the user to set an extra flag?
> There is no reason in this scenario where the callchain would make
> sense, it is ignored.
> 
> Also I don't think there is any other case when the callchain is
> set but ignored, so I cannot think of a good reason to have such a
> flag.
> 
> Also a lot of the logic would be still needed anyways.

I thought we want to stitch LBR and callchains.

Thanks,
Namhyung

