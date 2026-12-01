Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117678;
	b=YVDhG350zYaLpv1a9J7GDRzj6kFWousIfkYMebGVyO2waFpHVeHU6dHPjKgzQJNjRR5R
	 zY4a8mnlBrepxTRqBeCwUsHiSBPcbONNbH2+uJ2k5RF22sxV1I2L9iGOuqUP7L7C1JBL+
	 OUR/fbSNIy18ELmgidFopBH8Ul2NqFzpx7syp7BWxoNLmrO/VikI/MrOM/oAYX9fvEsBm
	 3+SquI14ooHJTblOCJLPkoN3YyDGAhQd2qcB7e2chzvFHw1d3KEvn0xKqeMsKhUQ2ct9H
	 mdJh5TDJiGL8Na8XZDeopJ+/nqrI1lTUL5LwqUgYC8nuDZm2/erHEAkMw1xFKjbAdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117678;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kTaa2WGYvnKPycfafYEYCeVKIvcfMJtuCpZdt4hh3Ik=;
	b=QbYkkDvRc2+RbiATjHDOI8TTlB/37xOQZBoVBeOTmNDJYzF9TlVP8VRHKoEYTO+PjPXN
	 leVh0J2Ab6tLRxY/Upil5EC5wzjLiWNOU2BSez6TfvU/imFjI3Teez9pv3VAvOOTLAFsX
	 DgcLMj4QXZ16QJc/G8T68C6I+r//4KbMT7ftbwfme6D8DAo6PqIJmcdp2r9CZGP14SNQg
	 lVi3VE0HHg1cx+3Dkvo6VwVd009lVY/yBt0dJHs4sLvacmivSwD3kE5wwwlEBIFbw6WyR
	 HPASIUPcAoAZxQi2wP58xM3SUkYWCvTnTR/katXUnNffUIWyB7diHfgl3ztoBnNoWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6yMhdLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93527606A689;
	Tue,  1 Dec 2026 09:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V6yMhdLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DDF1F0089F;
	Tue,  1 Dec 2026 09:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117677;
	bh=kTaa2WGYvnKPycfafYEYCeVKIvcfMJtuCpZdt4hh3Ik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V6yMhdLM3wZvaBFA5VUQ1UoQd+UGLiJNxckilVBod1MdngJLjgZqb6K+spZ7XiBd4
	 g/YVvMa/X6nff9QC1h9RPr8Pu/WN3xsswnyVWgmK7eWa2shZ1brsxzj/7zlLJ/orEI
	 M4gLA9m4p76a02XQGhdVCccksCBMUlgwDNpfhn8wQE1sUQDPvyV7GJKkXFkxKKYk04
	 7f48Swa+LjUPVDh3mBkicIxBhwWry4gqF9DL6szbmKsvT6hCzQKnFNJVIB6OqsXp1b
	 WacvYQg2xzJlvJ61iMv4QE7JGxYhpdV0KNXlDm7T/yohQCC7of2zqrXl0JhIXlLyQu
	 1qDRTESOgSLIQ==
Date: Tue, 1 Dec 2026 09:34:31 +0000
From: Will Deacon <will@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH 1/2] perf: arm_spe: Order padding before publishing AUX
 head
Message-ID: <aw6Up9Vkx6XQU1b8@willie-the-truck>
References: <20261015-add_barriers_for_perf_aux_output_skip-v1-0-5847d0578859@arm.com>
 <20261015-add_barriers_for_perf_aux_output_skip-v1-1-5847d0578859@arm.com>
 <awnPG6QADpRAgEzx@willie-the-truck>
 <20261127211413.GH861809@e132581.arm.com>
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
In-Reply-To: <20261127211413.GH861809@e132581.arm.com>

On Fri, Nov 27, 2026 at 09:14:13PM +0000, Leo Yan wrote:
> On Fri, Nov 27, 2026 at 06:42:35PM +0000, Will Deacon wrote:
> 
> > > @@ -487,8 +487,11 @@ static void arm_spe_pmu_pad_buf(struct perf_output_handle *handle, int len)
> > >  	u64 head = PERF_IDX2OFF(handle->head, buf);
> > >  
> > >  	memset(buf->base + head, ARM_SPE_BUF_PAD_BYTE, len);
> > > -	if (!buf->snapshot)
> > > +	if (!buf->snapshot) {
> > > +		/* Order the padding stores before publishing the new aux_head. */
> > > +		smp_wmb();
> > >  		perf_aux_output_skip(handle, len);
> > > +	}
> > 
> > This looks correct to me, but I wonder if it should be handled by
> > perf_aux_output_skip() instead? arm_spe_pmu_pad_buf() is called from a
> > bunch of places in the driver, including in conjunction with
> > perf_aux_output_end(), which looks like it already has the necessary
> > memory barrier. So doing it here seems weird inconsistent to me.
> 
> As I mentioned in the cover letter, the choice of barrier depends on the
> CPU memory model and the trace hardware. Perf deliberately leaves that
> choice to the AUX driver [1].

No it doesn't. The padding is written using store instructions from the
CPU, so they are ordered just like every other store instruction.

Will
