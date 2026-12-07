Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646562;
	b=FBCtt50CpyEfMiQgW7f+ovm1zQLxI2dXoaAWXjcKUOUvAVAQsGz8l2GpnnqTGbggLTQg
	 MNHZXdoqd5Ax4OcJSFqbmhi23MTe2AHRViQcAcaNQDR60XlN7vv8zdSvKYwFAuoTfVWX2
	 OTVahVQ7yKXzjGqUTBslPpKSprVSNKhkFLYgrihK/bqRtP29WYtCvVH/LK2hgh4onBshm
	 ilZqCx8VE/rrnft0sun4+PwxgotFfyClkSsbElmIvWN3VD5TMplrhnXw3I8iriOsm2XNp
	 fwrpPrHVl2orSh1dh815z7EgW5rv8FJfUZ9+t89f65i4x0HeLf0Xlsf4oiQ0PnzWWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646562;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hQN1cvVSB3wFKp8aiEaeby9v3PgmB64ogIaI3LAACWE=;
	b=E8LMsVMVY5EE9lXgG9YsiaV0732QQEUxu/lU1kUpMr76rFjMykCPb7zd145gqUuqyKv0
	 7mR76Ycs8wzQse//950pK1/JZUtcsE/8JQCFAbl39HVmBfrUvMcDYxGFF6pUCSjWrcTNH
	 1xx8A+ppArU7RSh7ENEQN9MnJgfCDxApEBZQsoyeIh6cywfKP4g8grxKvDMVP795bcATx
	 IfJ+Ic0RNegoQ1wviAcr6tepu4cfuN+f97Sbh6NFkgaH2a3Bz0+XJexyiSC9ANGXRIwN+
	 NNv/nmWPxN43P9Jc1SJPp5xZ16wmeelaHktGb+rjrCCFQfHBmYai3GoWukkOuyaT48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G9rAor4x;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DEBB606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 12:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G9rAor4x
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1F4F1476;
	Mon,  7 Dec 2026 04:29:18 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1F58B3F7B4;
	Mon,  7 Dec 2026 04:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796646561; bh=ef4NBtKfjlEi4XCLj2/4rf/AC15wtT7MhJB7K8yZy+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=G9rAor4xnuIKAeCmCP/KeeFe2acu+97Qczs5jkySXFXRs48pvx/iRcl8xEySGktyM
	 lJPCeonhAGZ2nRAN/B7QKekxS1P7peMRZAXSpIuMU27AI+URabY/rIDDc1qq9zdFza
	 YJBg+kT/yDNYn5jTLCda5huS9x9eiPdLr3RjTjdQ=
Date: Mon, 7 Dec 2026 12:29:18 +0000
From: Leo Yan <leo.yan@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v3 1/8] libperf: Check for overflow when allocating
 xyarrays
Message-ID: <20261207122918.GJ3159023@e132581.arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
 <20261207-perf_fix_large_threads-v3-1-7d7f40389d0d@arm.com>
 <sashiko-outbox-253981@kernel.org>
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
In-Reply-To: <sashiko-outbox-253981@kernel.org>

On Mon, Dec 07, 2026 at 12:06:45PM +0000, sashiko-bot@kernel.org wrote:

> > libperf: Check for overflow when allocating xyarrays

> [Severity: Low]
> This fixes pre-existing integer overflow bugs in xyarray__new().  Should
> this include Fixes: tags for the introducing commits (or for the move
> into libperf, 4b247fa7314c ("libperf: Adopt xyarray class from perf"))?

No. There has been no bug report. This is a defensive change to prevent
overflow when support large numbers of threads.
