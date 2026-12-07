Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.133.4.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641504;
	b=4w9GulKbdfwQ7p8qYHpnhVSxXNm3FYkzBPes15hoXjHe0PGy1lPnc2Dfj8M3DK7cO8o8
	 j6R6jQsPFCjKeCfJuJvN9Ij/1O6FxAmE04WB3VRoVGbIwNQ1E+3l7I//Tv12qA3WIV69P
	 E9ICEZDOaO6OCOZnwPWT61tR6pfL/HWjnP94cGWei+4DiOhGRo+b2BL9+Rn24a/YVKn6N
	 x4nfIGrxA67DdeAHY+QYe5iduuynYFrjIfKmKLO1lgFl+Px1oy0qXoVJzxy2ucNp4j3d8
	 nmrjvtIY0I+lS/io6x5WC676bhqjhOSxMTYkDrWUjUlQJNvGZleImGzUaBmJCTNKyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641504;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-Original-Sender:
	 X-Originating-IP:X-ZEDAT-Hint;
	bh=20gOpYCyxQHWksidrkmdpIT/1VdUqW4VNaLlZRDsnFg=;
	b=SYh5LcxRC8RbUFPQAck7nBCxrjDZI7ziwTAMJR32KlfGC4fqCVjbIcPhLA2nv7XrCEFL
	 y+40Cq5ve0xQm7pk+CqigoWhSBfY5zGxEG3g7teLgIB7yBQyoi+lAJWR6Uoljh2/oJZje
	 kQc0BQ1T/peFOpvgHoYNkvGNAXE3x6I1TGaRa6a8sXcP7XggjYsAmhjXhHKK9VJRLT9Xd
	 IpYVtZqQFdKXxP5ffVg2cQmLKiTJh/SK9ORypk+UHVxWnwUl72bIti6Xg5gRsGGpjxFoh
	 SgxHOsyUh2a8mU5OIrZRvShHPhvfmbBol+eY+pwTn1nWotMLR9xnSej2kf77bvyIpyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=physik.fu-berlin.de;
	spf=pass smtp.mailfrom=zedat.fu-berlin.de;
	dkim=pass header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b="AY/NEahE";
	arc=none smtp.remote-ip=130.133.4.66
Received: from outpost1.zedat.fu-berlin.de (outpost1.zedat.fu-berlin.de [130.133.4.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884EE606A31D
	for <linux-sh@vger.kernel.org>; Mon,  7 Dec 2026 11:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=physik.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zedat.fu-berlin.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fu-berlin.de header.i=@fu-berlin.de header.a=rsa-sha256 header.s=fub01 header.b=AY/NEahE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
	Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
	References; bh=20gOpYCyxQHWksidrkmdpIT/1VdUqW4VNaLlZRDsnFg=; t=1796641502;
	x=1797246302; b=AY/NEahEvIP4gq+VbuPnVZhuSDTqihcxMq1+90ERSnTEa6QuRfm80X/Q23auV
	n6JZjMmYNrE4KSwkfRO3XPSiECCCXAGkQ0GYXOfGkUxu4RymkYYyuyNEL0ab95WSQAhsCq9PBkAtZ
	+VwLu0JwyLnHLG86CsrprPzJohJiFOfpgvzhOTLeKNNyXZt46mjwIxujkuWfAchp7cqSr1Bwr0upI
	ulCCKbLLVcMYRAN86hqouAuRt0Ne+RdM2FBHsQmD4QlAYfTPmzkQFulWTIi4rRNLtm+c5XGiUN8m5
	rpkdxBTskjbpyyH6f/jkaQ3TxoAsYwSoSubJZQvhWDdCLjNP2Q==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
          by outpost.zedat.fu-berlin.de (Exim 4.100)
          with esmtps (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@zedat.fu-berlin.de>)
          id 1xaWWa-00000003FUv-0oEZ; Mon, 07 Dec 2026 12:04:52 +0100
Received: from p57bd95b5.dip0.t-ipconnect.de ([87.189.149.181] helo=suse-laptop.fritz.box)
          by inpost2.zedat.fu-berlin.de (Exim 4.100)
          with esmtpsa (TLS1.3)
          tls TLS_AES_256_GCM_SHA384
          (envelope-from <glaubitz@physik.fu-berlin.de>)
          id 1xaWWZ-00000000IpW-3vo4; Mon, 07 Dec 2026 12:04:52 +0100
Message-ID: <f52c45f277152817d8b2af95262035d727e09375.camel@physik.fu-berlin.de>
Subject: Re: [PATCH] sh: cleanup dead head_64.S
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Julian Braha <julianbraha@gmail.com>, Yoshinori Sato
	 <yoshinori.sato@nifty.com>, dalias@libc.org, Rich Felker <dalias@libc.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Geert Uytterhoeven
 <geert+renesas@glider.be>,  linux-sh <linux-sh@vger.kernel.org>
Date: Mon, 07 Dec 2026 12:04:51 +0100
In-Reply-To: <20261206233915.3613110-1-julianbraha@gmail.com>
References: <20261206233915.3613110-1-julianbraha@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-ZEDAT-Hint: PO

Hello,

On Sun, 2026-12-06 at 23:39 +0000, Julian Braha wrote:
> arch/sh/boot/compressed/head_64.S has been dead code since
> commit 37744feebc08 (=E2=80=9Csh: remove sh5 support=E2=80=9D) when the M=
akefile made
> head_32.o build unconditionally.
>=20
> Geert and Arnd agreed during review of that patch to delete this file [1]=
,
> but it seems this was accidentally missed.

I will take a look at the end of this week.

My vacation starts tomorrow, so I have plenty of time for SH kernel work
again. However, the keyboard of my laptop stopped working last weekend
and I also woke up sick today, so I'm not very productive.

Luckily, a replacement keyboard is already on the way and I hope to feel
better again the next days. Looks like a normal cold.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
