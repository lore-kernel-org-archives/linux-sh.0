Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811096;
	b=4ViyYZ0dfRehJZmdcWLCjqafL/CxW5zHABDgTafZQnSreqgNpsq6saHqv12RrsH0zEMW
	 diq1JgJV1S3WpqotZi5CMi3qZpBbODUYHkROd3WTCXHYPcvtcYtWdK/SXdOkZfyvkMX9B
	 YW/aZODtpBHOUOL2UemudaiZtHefR5QtU4KkZx99xvxIhUNy9/mtDa861covhoRYXAkHZ
	 u1B9ezUXKDbRzMt7tLdTxYc9D7iEeUCAH+7E6pWc31ZjxghMkUhZ4++vwa+l68m1fMBSr
	 CG4AME90st3Pxv/Ic3u17wu5rM9GZmwZDiCruABUoAz2PGF/prCPZsX9A60W9jfqTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811096;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=wGB7wfnWQ419XYB2gz3RXdCh9QhUI71fQ+dMDYM8lROPhIM6GM9WtxgXgGMSYKarQw0T
	 M2hiz1NiixaC3vasykRIP8DTjVAVN2CikwcZz/qED99kH4fNyp0M2y6Caz91o9ZpSME6e
	 DB6iXKI55xqYE6MPJEEQpRajKec1c26nTjSQGdfsiBTrO1dM600Rlv+twL9aiL3lHbxUA
	 qtyiT7X+L22IUGRA4teGRGoI+G8p/o3BKNR267eLr9RkOoHB4dOQMKi6h/3IYCPcKQ7p5
	 +K2uU1gvfDyVp7UQFCNDXOa9FRDzaRW1oyP219J6cy+8t4gpHXDGu8xpUddfPMg0k0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=MvgeomWk;
	arc=none smtp.remote-ip=54.240.8.126
Received: from a8-126.smtp-out.amazonses.com (a8-126.smtp-out.amazonses.com [54.240.8.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F74606A31D
	for <linux-sh@vger.kernel.org>; Wed,  9 Dec 2026 10:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=MvgeomWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811095;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=MvgeomWkgA35By9ZzSScm8SR3VI5MbfPDNfJMC/tADqSDHp7BUH6HvOGcC4WTSOx
	PJOQ9Xo750FMV6+gZa9ObDKyK7lrTTHL7l9BCzZmzqMmSWTn46kokeP6OS92xf5Ysyj
	tJyNkNnCrrUW9G3yeP79ajts4uEsGolKLSsHP+54=
From: Customer Billing <support@mslogicmx.net>
To: linux-sh@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8B?=
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a497c71-df591036-aba9-4741-8495-a3bea87e5dec-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:11:35 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.126

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
