Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.21.254.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053110;
	b=Bei0zvU3u2qy6IgQjFFAbuhLIZduvScE9aKhnOp55aCPZpY7U1ZASx38OswndBOROW+1
	 iHhpIVNoL7qqtViiXQr/F3qWHIIEJ2WZ3oRNMCCHfBdqGyZdTLe25d2gTNu0vsglbmD0T
	 ia3fBJ9zijOde9J5GvQJ0O2HbQDel8VnUQM+XhVlcIpJ+hfB8YWsi2rn3v0XDaeskSx78
	 Vs0RNfpOoFsjVidtcmQXyFcF4ZZWKUQ40i5IQkipIOBsxsnbIO7JUZ477qIapUp2+OqFa
	 tZW7k68zwUwbAUvfYf4xL/b4pX+e1+monOjRYJEoz9MRy0XkOfS2nCJOHDDT38eLdVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053110;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding;
	bh=XZuxg5cQf5YJDwZCKye+kjSJEYReDOb+Avsnw3fVKjU=;
	b=d4wzUFYWDMmD+E4vbfAvcqM3/zRAtaxSyJ+1+zc7L/g9ZgR/sDdMYTYOMbrQk9eJMduU
	 Y/HUifF1FZkEbtByUQB2haeoQMlo7WuQK2hc4mIrkPNI61uYZohtL1Wt7GEz4jiXTSkrr
	 FNgm7zDFOtVuOAw+J8EwFsdwy7l0AOyDMHTFVNVH5QuXGPpbbOlhDtVuVntd1t8YmG7Gv
	 B4jLamcD2iwukKhL4H4Iccw6JQqlrI6zNOWgvb/HMYRPA3DkiojXiBcNd2wQo9qMwgDTZ
	 FYHCAgE7DZEsSt67wUbQ+L4lirCGOsGIITPeotV0MsjMf7SJxA7qKo6F4Rlua8eEydw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=firstfloor.org;
	spf=pass smtp.mailfrom=firstfloor.org;
	dkim=pass header.d=firstfloor.org header.i=@firstfloor.org header.a=rsa-sha256 header.s=mail header.b=D3hxtbrd;
	arc=none smtp.remote-ip=65.21.254.221
Received: from one.firstfloor.org (one.firstfloor.org [65.21.254.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B955606A31D
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 05:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B955606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=firstfloor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=firstfloor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=firstfloor.org header.i=@firstfloor.org header.a=rsa-sha256 header.s=mail header.b=D3hxtbrd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=firstfloor.org;
	s=mail; t=1797053101;
	bh=MEIBQKonXlWxvK7X0OdBXYweizG1m8ZbY2YBEsS/63g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=D3hxtbrdEkkzPc85G47Fom1FZxWzdjjcuHvCLViYfd0xjH9fu6kJBnOjnQngf5L88
	 1daryngnsfCAA2kLMHtzySMN0LBww8ffwg2OvbPMdXOy798BMNdDYyomtO4UI7BHo0
	 92wRMUkpC7/xkKPbmWipKXzUIkoZHyYULeAH8g0U=
Received: from www.firstfloor.org (localhost [127.0.0.1])
	by one.firstfloor.org (Postfix) with ESMTPA id 73FA15D9CF;
	Sat, 12 Dec 2026 06:25:00 +0100 (CET)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:25:00 -0800
From: Andi Kleen <andi@firstfloor.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Andi Kleen <ak@linux.intel.com>, acme@kernel.org,
 linux-perf-users@vger.kernel.org, Andi Kleen <ak@kernel.org>
Subject: Re: [PATCH v1] perf record: Don't request a callchain for user-only
 LBR call graphs
In-Reply-To: <axzGOgABGIPfk1-H@google.com>
References: <20261211045449.2690082-1-ak@linux.intel.com>
 <axzGOgABGIPfk1-H@google.com>
Message-ID: <085c7198f7ca632b49f853cebf43a1c2@firstfloor.org>
X-Sender: andi@firstfloor.org
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-11 19:57, Namhyung Kim wrote:

> 
> How about using --no-user-callchains to disable it explicitly?  For
> user-only BRANCH_STACK events, it can turn off the SAMPLE_CALLCHAIN.
> For normal events including kernels, it can exclude user callchains.

What's the advantage of requiring the user to set an extra flag?
There is no reason in this scenario where the callchain would make
sense, it is ignored.

Also I don't think there is any other case when the callchain is
set but ignored, so I cannot think of a good reason to have such a
flag.

Also a lot of the logic would be still needed anyways.

-Andi
