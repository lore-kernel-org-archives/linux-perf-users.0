Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732364;
	b=NsxJ7MruVWUHDfIFXOdAdn7Tn4shzaOLs6boUf2V7E7dyFl7f5cKOw5bMmxhfvRdE8OZ
	 Ku2oybQC7yjUYd1Pe2NqQyLZbLEyPlY0PBG4s/tLbwLh9WY5wceEUIEuX1v1uvYpxQIwn
	 Zf3lOzTIsOMDE7GSDQ8HsL7+WPSj9SHwyoTew8dI3640yffVu2MUIIRGbXylgDF15deOn
	 85XzSmnpkJNd9T36rjMWbrK4HxHOCXRNxbMEH+iEONBYcH0dxhOvUlGVC+orT6nqVa9mO
	 QVq7nC5n8izGo1mpnTTwX8UScuBS2QXVwn1ZCUN70LYRSS6sJTHekrNDzXTqZqJRTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ri72tqObFUaGmNHdzoSDawoUXQw08svcndlWgDVT49g=;
	b=ZscbApxSJpz5KjlZmVLFFJXwM3IQs+EHovxoBHYdxsyCf0rXhRHBLa8T+r8gsymu28sD
	 Vkeg55SH7uyfjQ4xxIyToWACoJwaAkkQFQUWx5ne1JBb5Pd/y6ee2KuRJCprvlSoQ+k2N
	 H4m3UAdZ5lIc2p+rUGzUydonSXRMlUm31x5gGv6uSKVq7ssEgkILLu3An3JJ/kGtZlYCo
	 MWep7BSiZ4RjKziWBwKg59cmHyv5fe59gpuwrSmA8OQWkvApHFLnVRnX208Y28b4UAgkE
	 GuiLitCFb4K/Ur5mW30yLN13r+7BjFfThUiIki3ArARuoVhNC77Hrf6TBPv2cLX2GjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLtwNr3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499F5606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 12:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLtwNr3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C13E61F0092B;
	Tue,  8 Dec 2026 12:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732363;
	bh=Ri72tqObFUaGmNHdzoSDawoUXQw08svcndlWgDVT49g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WLtwNr3eNHXuFjyBYkvAj2jyMViu6AI+GykNMgs7t6xCdkWmH5PqOR7J95j9ZZcJf
	 wazEChtDFyMaUzQ3oGM0F2aFH5+0ISzZ2wbsRZVPwV8tg8pzkvO1IlgS7CJeSExnsl
	 zqMC8i1COB9n3AbwrogqRBobQbr6rmW3Tn65Stq5rPfygYyuuROv9VrvbfNUr5/rzc
	 w5sQydipPjp7ISk3PfIrnCiD/9NJD1XytzAbSG5MsH4MPxpdCnBwKwlySFBMtibac3
	 o/Jkl2g+7TUuj43FiSMWrB6NybkkTxN4RHa1ZA3VNGiJWrrB0P5Y/Ua7pOl7VR158m
	 g7b2y63ussmaA==
Message-ID: <sashiko-outbox-256441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/core: Skip cgroup attach IPIs while
 perf_sched_events is disabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208-feat-perf-cgroup-attach-ipi-v2-1-089bf143da09@linux.dev>
References: <20261208-feat-perf-cgroup-attach-ipi-v2-1-089bf143da09@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:19:23 +0000

> The perf_event controller is implicitly enabled on cgroup v2, so moving
> tasks to another cgroup calls perf_cgroup_attach(). For every migrated
> thread, it calls task_function_call(), which sends a synchronous IPI to
> the CPU the thread last ran on, so that a CPU counting cgroup events
> switches to the new cgroup if the thread is running there.
>=20
> Without cgroup events, no CPU tracks a cgroup and perf_cgroup_switch()
> returns right away, yet every thread still costs an IPI. Moving a
> process with hundreds of threads, such as an inference server, then
> takes milliseconds, all with cgroup_threadgroup_rwsem held for writing,
> which blocks fork() and exit() on the whole system.
>=20
> Return early when perf_sched_events is disabled. Per-task events, such
> as those of "perf stat -p", enable the key as well, so the IPIs are
> still sent while any of them exists. A cgroup event enables the key and
> [ ... ]
>        16      4.1 (3.8-5.0)   3.7 (3.6-3.8)     -11%
>       128     9.8 (9.5-10.1)   3.7 (3.6-3.8)     -63%
>       512   21.6 (20.8-22.7)   4.8 (4.7-4.9)     -78%
>=20
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-feat-perf-=
cgroup-attach-ipi-v2-1-089bf143da09@linux.dev?part=3D1
