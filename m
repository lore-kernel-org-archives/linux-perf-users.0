Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198012;
	b=XoqkP4gxhDP4A++RHHcR3RWRfMl4+wnytInZ282UdfPAoGpLLywHR2hIiNqKL7ICyYrc
	 Yw+lB/2yhy7MzFQpjonZ5cg1Qq1dR1ndtkPeJKCpk2Bjypdba93I022g1mtmWMLak2yJ3
	 sYH2CPYgT4ma8KLJV3Pc7CXPyeYe9wTdFqtnGiGCpSYbPXLV9udGabCLViepYy/CfEgQq
	 4IqAlAfmhYZ4EZ0FZVwMOdD8997m/BM9HYNMbx3eR7TMt0lzwMF9RHUlX3IXK+q6afa+h
	 RLqek1Z2ENIY7kAh4QsOiJg/hAEfKO4cgaYLhXj8Qpb+Rj0vlSG1V4H8cw0nFbUN2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198012;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=vYYjtpWZhsSuakz0bXWfbjA7mm6O0AC4+hzVb8yl9Jo=;
	b=Rf2G6XFfS/Ou7R82J1IUuvAgIQZwDbnHozYGcHmWEFQbCp8va+KrvtS1m9wOkleEkAnL
	 6vq8DV1H5yi97EE94CdZxQX2oRc3JLUizj9ydcYCGyDm+hvyuw9hyZtO7VwLenbcWTTgY
	 HRHRcW7cstSDA+6gMIcLfIO947H9gX5f21mXfSimjSOXwQP6sHZ9IWc++MeghHxC0jRku
	 Qc6YpNEgwHHEhM1/fmSYd72MVIzj4pep0J5W95LwLGNfHT922VE9Ch9frv7xtv66/+tpd
	 rfJ8e9xiCOYdRZCYALJTYn5AoBJtnce7bAwByuL/inibqVH43vvxucjTUFicEdI7WWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UvHsvEMy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7F3606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 11:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UvHsvEMy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798198010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vYYjtpWZhsSuakz0bXWfbjA7mm6O0AC4+hzVb8yl9Jo=;
	b=UvHsvEMyDgKwFtD/VU1FAU5UdZnW5l3jSdy4mI75x7jQwwFhiltQaU+ymEZxEHoxwjGS4t
	R8iTcyA4uvxcX1OEQ/xKK0MjXGPiiQxJuimnbH1Hzk4381fNDb1ADUfZqFuA87CDQRpQwf
	bewBSlc3U/O9emr6CTj9WHf6jXUSf3U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-177-u3VjJ9r8PHyVW1OxTrdehQ-1; Fri,
 25 Dec 2026 11:26:46 +0000
X-MC-Unique: u3VjJ9r8PHyVW1OxTrdehQ-1
X-Mimecast-MFC-AGG-ID: u3VjJ9r8PHyVW1OxTrdehQ_1798198003
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 66FB819560AA;
	Fri, 25 Dec 2026 11:26:43 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id ECB801955E80;
	Fri, 25 Dec 2026 11:26:38 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Fri, 25 Dec 2026 12:26:43 +0100 (CET)
Date: Fri, 25 Dec 2026 12:26:37 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Message-ID: <ay5S7Ut7I6FIDExM@redhat.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
 <20261215234716.26-1-ndokutovich@gmail.com>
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
In-Reply-To: <20261215234716.26-1-ndokutovich@gmail.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/16, Nikolai Dokutovich wrote:
>
> +	/*
> +	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
> +	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
> +	 */
> +	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
> +	pgoff = vma_start_pgoff(vma);
> +	return ref_pgoff >= pgoff &&
> +	       ref_pgoff - pgoff < vma_pages(vma);

Perhaps

	return ref_pgoff >= vma_start_pgoff(vma) &&
	       ref_pgoff < vma_end_pgoff(vma);

will look more readable?

vma_end_pgoff() can't overflow afaics, do_mmap() returns -EOVERFLOW if
(pgoff + (len >> PAGE_SHIFT)) < pgoff.

Either way,

Reviewed-by: Oleg Nesterov <oleg@redhat.com>

