Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275891;
	b=K9JAE0sRReAcqLrDQwmOf5L8t1x1SrkWi45Y7VKg/iUTFqfZY4wrZ2ir2oi0ZsDonQYK
	 8uEINCpEQacrApBE1vNnkKG5i4g2bcKcH5hvahto1kisenIi/tgdCekYxkXwThFUQl+fW
	 pbfLqzuS8C4cBUNGJyhDC4ljJvWqoGfOPDt8UsYfyfZ1stY/Z+BJlhOHvHFwOkaBS48sr
	 8rVlqOHXsZCd73O8fbWAmWdWuUeRT+Dj/c/SditkZIRjmOvM50WoIC20pbpEzezJuHTCH
	 ldl9pkv3drdAntlnXl9sutVmUFvKcpxDmtog/T+UEv2u4aXlxtfMxSO7bp7Tt0R058g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
	b=qTZavBvDfVaXkOYxS0MwJKQsDZk5R9o3jbPWbVbVdNKcP+2sYq1uc70eTaJpyGSVgTph
	 w7H/XO5fkx6w3WnMHZP8Mxdatp2RQY7pjXZNDMnJ8wAciKF5N7+ZsY4yUQRK0gnp+D/nM
	 roiKR9rMsxN9O8uivc1FVLmmv4QMQVTlnvAwCTIQAwq4lbCTJ13zpSUAV8o+8oiwdn0Lv
	 rzgnDowwq2RxOg+9yZ7Bqcfq4UHjbcZb2pptv9nnWVhLCSCDKMRwvxv+1SavOx/XwO2dC
	 n8CV/PhDhnaNYAm+z5j4aipdGjORi1vB7YEzbniIv33vIjT+i4O50WHJ9tVvAnf+zJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T3u0RGON;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403DF606A31F
	for <linux-sh@vger.kernel.org>; Mon, 14 Dec 2026 19:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T3u0RGON
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so903054a12.1
        for <linux-sh@vger.kernel.org>; Mon, 14 Dec 2026 11:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275891; x=1797880691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
        b=T3u0RGONowIvrOKtJe1xZ7FTM3b+z/QPdBE41wC6hawdomYA8x0W+fDzjP9RRqJSVN
         PsOQhfcx9NJ8rEeihxrTr+k6v7L3JAfR+9CiM9eE1KMWpm2jfXoFb+sO/DTy71dcfw9t
         tZDk+LYRISypezkgBz2ZWzIUDXBT2Ge/3tNL5U+OpjQ3mMkvg3OCNrhFci0msQmOrwQb
         D5bZt7ECG9NBYBHmCKcIOofe1Bm9QbeiROzKQVlCRow7lfD+5NgTWMLJR9rzJQ+tX5Ny
         e1jQSW/HbfUtGf93LeKOKNx1li9dC6X2KoCvKEVmG12U8a+MJpSmI+MOhnqqHS/t143i
         Ef0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275891; x=1797880691;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8739OvS4y4fVXKnO3RH7DmazN0pWmmP2j7h3wt1BswE=;
        b=go6ktScLzroWT2PycOdwgg25DP/05sHOttDth8elAj+LDsjld/g/HPmu428wNYQYxG
         nNNFYR107KfYLf/NFr43Wxh6uA3PS5EzQv8l+yvcM4+UdRZL//mI1bH+MMNdTv+RzpmA
         F2fjFYgaVvabzbvQsA7ZHLGjhR2hnYRfvETWfOWeQlK7J6n8oFXxOxM7V1fFiqTuPvGf
         u4NjykXUQsIf2/rDYmND5GAF6ucDjtJse550TRXJVrifHUQRhaOwT7OW7m5S7YAE42bE
         8H8Omnf813RvaZunBWai4m3Pz17ys1xQ6QH/kppLngsZryiKGLQs1i5DYaMrLszpWQJ2
         9BRQ==
X-Forwarded-Encrypted: i=1; AL+hErH+R19Vtl/L0l36YznOgLhhDM30RyU+KENFWmA4FNMSHAcv/RlNfW19Bh5i7Q4RTGvOdjlivCxk1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pA197JML3+pjthYEHkfGJ1qXOgc7O2ADe01lE8ZgJ1Cawsv7u
	FhU8DxZcSq89kSK1UL1IqKPjq2brXEVTNVB6uvqewlnE1d2HVg5FQSb+SpcJ7svmP54=
X-Gm-Gg: AZFdTZcGL0ciBhJKCp40kXo1FkQ1xoBwz3heGszVc+9bA6Um/MUYSiQWjz9HMMBVot7
	XFCQSiZvW3YJzblLmGrbipcTVJuGMR3W6FZBHQobGVRynUDNkqhShVpSwSb4A0SBBhmHvfY7zJG
	nz1IXSTPzLLrZbgvjBsThQ8sO9n7I3pipUqpwj+QRnFWa61ov4Xq6fVvakSKNihGchYHwPzjadS
	RCttBq6zVFLqPZ95UrLPWni2+zCiN4BGZDGpGF4wow7yuTEJ6jW4+sSwkDnuyk3dVQHkVCyct0w
	Sptqbc92vigbgjGCh4g+GtmvUtSL9X0a/qW8KunEpApzN1kFGTeRKxyCHIAEPh30Psd8ZR9XCZq
	N8QhvaG9H83ExuEKAzFnIdwocnDWa0km3hIH+qrUxPqqis6JzB31XWRCL2Jlk5vFVW04EW1v6YE
	C9iGhwJ0DlMEYtdyqtop4NOXnvRJUa9py1PWAfiG0kgtEEsGSRn0rl3t3sk4RrvZkYvVT+LhZIO
	DWSG/cM3BkSjxJF9O/CvtJbeTXp1sdw00oFQ2w8wGu+k4hCWLLGrKRDeeh8yEyFH3YdQvjb9ic0
	C+Vy4y9Aq31+ErJ0yY/nCntNRjUtBV+fwixFi4ODBwa1+IL5LMx76nh4BNeUw6sfNTgo1ZE8/9d
	xgfnyy5mIZFu3WMfh5U1rUltGvUNOEpNbkpnl2w3wmD3+LhHU
X-Received: by 2002:a05:6a20:a124:b0:41c:cb0:9fca with SMTP id adf61e73a8af0-4233e93a2c4mr6822231637.7.1797275890725;
        Mon, 14 Dec 2026 11:18:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm4588456a12.28.2026.12.14.11.18.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Colton Pawielski <colton.pawielski@gmail.com>
Cc: io-uring@vger.kernel.org, Helge Deller <deller@gmx.de>, 
 linux-sh@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
References: <20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com>
Subject: Re: [PATCH] io_uring/memmap: give ring mappings the kernel's cache
 colour
Message-Id: <179727588989.139669.4956008099322509446.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:09 -0700
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sun, 13 Dec 2026 23:25:05 +0000, Colton Pawielski wrote:
> io_uring_get_unmapped_area() gives the architecture a NULL file and
> MAP_SHARED so that, on CPUs with aliasing data caches, the user
> mapping of the rings gets the same cache colour as the kernel's
> mapping of the same pages. The colour comes from pgoff, but pgoff is
> only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
> it is 0, so architectures that colour shared mappings by pgoff (sh,
> mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
> mapping at colour 0, whatever the colour of the kernel address. This
> affects every region mapped through this path: the SQ/CQ rings, the
> SQ entries, provided buffer rings and zcrx regions.
> 
> [...]

Applied, thanks!

[1/1] io_uring/memmap: give ring mappings the kernel's cache colour
      commit: d89a4cc5885dfeb0ebe6d27c3981080d88c95422

Best regards,
-- 
Jens Axboe



