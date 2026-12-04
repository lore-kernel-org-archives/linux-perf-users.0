Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402786;
	b=lsIDgco32T1dmJG9UvA1qoVsUboXRfVcMEk5l01aCJ6xjcgx6RGncJlRHdTSqJofIDS+
	 5jfa1itCpu0HrWAsOlAIF4618Z24gtiN6B6XlNIUoBQyOWhJv0c00JSPBOQJBOWJRkoOZ
	 LX9BdvI9rr3ag4rPd67oiDlgM9ABwoWsU64XkspNkUbpMFIPTmSfw84935PdE/SkVKuBt
	 ISl5wfxLIvyHEZlRJYTAOF1rJvTrcoOeyNPEc836L27nn25uJHNd/ellggnbQEzmTqwMe
	 xb3X/yadrgSOY/RaGS+mbQNFQ4V6vQJYtq1+QnxbKWqUHdirseIcWTHNQEJYpgAeERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402786;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pt7Y5jDtLv9UBQJM5GVBDmKB/YrLfqNx3SrJwJ3PzlI=;
	b=2ZXUNpMGRdqpV3Tdp7xyExueSiUS8A+gK1DYbqTx7XiCozhfvlj1FHOW8gi6s/6QJkcp
	 rNtxdJsNEZzqdi1otnX8OHiP0viSWlVHJxHrNHezyNckrz6r8FScZIocBqUj7+JkE8rNI
	 YrfOYv3/ncE60nfLPk23LSWKhvy73WP1SFMWLlo/jamCx15vgYjuSq4dt8pUDcaj9Ow2w
	 Ph+Bdwk1zDkNdh5iJlLrmGx8X6NjdAWs7OO3XbL/wkN9jO6fWpDl1eQ4HcI/YoOU7FHtI
	 TQHFL9GyWjp/WfszcIYr3/uPHVUuPTN3JpwE3BpwExqPSLfwalQRKxh488ud5G4GfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BZy6WxQl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86FF5606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 16:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FF5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BZy6WxQl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 07E5414BF;
	Fri,  4 Dec 2026 08:46:23 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 737B83F632;
	Fri,  4 Dec 2026 08:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796402785; bh=nxIqwKUuqiPMGkUdDc/QQlxQnnqJpHL/glR7KXb60iY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BZy6WxQlJiPjr+Zzza/aDnQe2HN8EVGwV8KFbXycdwY3oH6L21DhzzAQ4/dRMid5L
	 QJeLaX51vrpisDhB3CJPxbFBmcgNHXsoJOcfk5mJNzbbQ5/2y8gMcqPeNVKKJLrhp4
	 evaYktI4a76SDGvCNYyRrY/QYV2O+x83x9wDFZdY=
Date: Fri, 4 Dec 2026 16:46:23 +0000
From: Leo Yan <leo.yan@arm.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Terminate the discovered node array
Message-ID: <20261204164623.GE3159023@e132581.arm.com>
References: <20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com>
 <10933bc1-067f-409c-b9f6-1573e778a612@arm.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <10933bc1-067f-409c-b9f6-1573e778a612@arm.com>

On Fri, Dec 04, 2026 at 04:28:38PM +0000, Robin Murphy wrote:

[...]

> > Reset the type to CMN_TYPE_INVALID when discarding a child without
> > supported PMU events. This restores the zero type that terminates the
> > array.
> 
> I think I'd rather just explicitly clear the sentinel element after the
> realloc "adds" it, that seems even more robust and obvious.

Will do, thanks for review!

Leo
