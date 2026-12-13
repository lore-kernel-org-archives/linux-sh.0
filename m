Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200901;
	b=l3UuqBnyfR6m/qTVDWSgPbQIQ1KexVYpS/Cip+VJV8xFWYdpCGpNdtpt6uNr73bBALs5
	 9wDmQ3SdgBnBngzRpats/qnYY5toH76cQbjVETbu25mC1wGeGAUki8cYFbvgVFiDRO+HX
	 jjFnjIOp3ChCTxKVc3CfoQG2R+r65t9HBG6CX4iRTdDWWWh5ep3tSBuZdr10COkGVIKWL
	 iKuqEIiR0YG+7cYMzH8SL5JgtAOg68quHcKJPnH/wDr8uqQzy6ZkQe1Xzhd5uVpcLwhXm
	 XvnxrYblMRaDx59Nd1Wga3i/Ew+vXYlmlfE6VdYEEJt+uEsfyz2c0AqTjaT9OZ60tGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
	b=XB21waV3KM77a+YYbszw3wxnA/HR9y7AbPldOuzlr36Q4LDjMNFRbvOjkHFU2kG+csQS
	 jFYnnAtjfaXfCm1tt6hWcks7wo/4fS+zVcaWEiNiuYYMeXq5pcyClFHecXqLgVGYjsl9c
	 ZfCcPX/BT9xDLIQ6n4l1hkPWbd4PbVw7oOBScOAjZk0t2BeuabaYQzGde8JrtMt+FgRAu
	 H/UT8QlSPLN9cB+I9lmkfP/7JYyVxBHnKN4lQa1mTzLN33Gfg/OcXQ8gl6Mq2/0Pi6w++
	 zeb6Oi657HMgIIPIGyNyrAyygT6fl5HFWTc3ebGrshyjXxkOIE2LougxM/+oT5Yzzbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EBOfQc/1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A53606A31D
	for <linux-sh@vger.kernel.org>; Sun, 13 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBOfQc/1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDFIivw2188432
	for <linux-sh@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=; b=AyailCx8kpsvlMlb
	TkAIFO50emn2JETPKzhvEqngFllWua8SvK82fkgVI8j+GrYNg0Toc5fHFuugEH6V
	WbvFo44bcqA2/fNKC0SNBalWZxJL8LN4pj5Sr4Owf4oCoqNa8E5r5jh2mBzhIvKB
	w7vhfZSFCLBb7j+DedeFT0yNn+4WmSDMTBix4XgLvLvo9KpR0xt3KY/kKNupF/C4
	MMfXMR3ZpHbPCqevu5cgH0lI9XBBECcZBECEciyLO2URUZUabpqzwZOKykI71okm
	dyK3OyDa5np95nDtjIRvZ2BACebukCg7KBgIr5h/MDv6C+1eM9PVtS1lHf7RIkRU
	PuKyAA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq3mnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sh@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e6eed6e76so84332321cf.1
        for <linux-sh@vger.kernel.org>; Sun, 13 Dec 2026 14:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797200899; x=1797805699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=EBOfQc/1q6w4XwZMBYRb8j70NiQXHGIZUBUWPIxQD717M+P0rk24CGOHo2QSL6vMov
         H/VS7rlqqbihxiMZ41Ou/Va3xrbfp4G9Ka/FmLDRuSF4WWv4x4yKd2NQ7MzAF3QZCbEP
         5JKGGUCdrgpsMqKT3C4svweagscf5sT3wzZvwJhi32N1Fkb398inEfyD1rav8drDZSaD
         psS2dizwzpBFH8YgxkwXDVbZX7X8WX0mloJvX8uhBPA+Orgnr5KXrWjSarIfTrM+3oyO
         Lmjsq5eoJv1eX2qZehZZin1ZuQd54kRVMYGKFB6PqGGajhKC6cVlOlNYk/jImLHlQMDm
         4Udg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200899; x=1797805699;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=I1ZtKJavQXU/j8Pz8KiXYliDf331tEZ53K9I26KHfKd3krSLXmevojS6joCPmhph7a
         e8hNDQJB/x/oP1CoQPm1sBv3Vqbn7CLWRJrM8Y4cKHaxPdsLzQXcj+Q8JjrlXwt3gxxI
         XDq3tOVsJq8vfJquoUFFyvf6qv4HfutU1Hebwz9N3o8Y4NFfTY8d3QcbLuoxYg5sEcJg
         26qBj+TPKVw/OnBTw41CMbMrgrlWek6cOoMSMRb9j4v80gbfwVGsvANi+Ckb7+TE62Om
         7hmaXdsjju+BfC6Obu+LPcAfdhgWl+VsqoSH9hNYFkXXAGLPvK/gCOvIxgurFFxz8rPy
         VqHQ==
X-Forwarded-Encrypted: i=1; AL+hErF/nJb30cL+BnqV/9XWXa9uw6JhCtQmet0naReT6TzFehPlXhrw85kpBKub2lSiasgsnI0GlpNsrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+uLA950DdCrbEvb+gXhf3SfwCzZC2a2XKW/QmFlvAcvtmtEjZj
	/QNks/L8zNfmCZltAwKX8dwGrTztQ/IW0zvrKnEbicgIqE+xGJNpTJTxv7h7dYBrjWZTgdN1EbZ
	BI6a7pCpCQWGUlS34KHtdvO3m5x3So83OEd5smjpnZvJlqUQgO+hQ8eqjrBcZhg==
X-Gm-Gg: AZFdTZcdQyN7sTA0vjPN2k2UexGjD349P1KZ547U1ygI0rsFZo7kMkyBJA+k4bTAq0n
	cnTG1tT1E74Ny9C44mXv2hTeTo/gxk5AXxz6d/MbVUvGn20CErfIXDEQgNiyLcALCBU3/VU+I9n
	/A4HyibXJ1ZcLUhIWPDo1HYTnMuy0nVFH2EJ9BIExsBmLRZtcPcuOFtqF8u/FNHQI2T5RbhZLvC
	xEE4IQwMoXeyy15jO3RqEUnIpZIkqtULh9BnNHFtyj7HIHp0JlV2PekoS/GMv64mk9rlJyUgZ9G
	qm/O+cS/nyfQcHod/vW5ECpPe0o7yvAOzP5XQYw1LORl9y5hO94Hq3X+/vOhr9+r48BkL6LdX+A
	rRL527JmCyGtho2V5HlRRSR4b0CTiouv3Vx+MhB65sToEVF86K3YEa6lZ3Bb/3QFyd7kGC4AHQL
	ggZ7VZc1d7zS7ZlRgXXA==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7251061cf.74.1797200898737;
        Sun, 13 Dec 2026 14:28:18 -0800 (PST)
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250241cf.74.1797200897977;
        Sun, 13 Dec 2026 14:28:17 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm6341703f8f.46.2026.12.13.14.28.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:28:16 -0800 (PST)
Message-ID: <94e10187-70b9-4aad-8732-80e3e6458a61@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:28:13 +0100
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
Content-Language: en-US
To: James Hilliard <james.hilliard1@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Helge Deller <deller@gmx.de>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yoshinori Sato <ysato@users.sourceforge.jp>,
        Rich Felker <dalias@libc.org>,
        John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
        "David S. Miller" <davem@davemloft.net>,
        Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>,
        Max Filippov <jcmvbkbc@gmail.com>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-api@vger.kernel.org, io-uring@vger.kernel.org,
        linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
        linux-fsdevel@vger.kernel.org
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX9aAJRHPYC0zl
 p7wvgv333IIOzGs3IPdsnG/zjBUxTrrvzpQ9Bg04JMMtcAGmPvEEEdX6Opptx2OTj+Br1KE/yrk
 aLJA4e/poigH3zFsP7ZMYj+DNVOHYyTL7jBNrwffr9TV3g6zWri2KP6iQeAcKgY3QEJIHLxkEx0
 4yIUUZdsn+i1KoW84EvCwsHm3J86nbjaW0po33+ZexQLsadIqUf7riyDUABZso61F6IAEcBQdam
 E5KSPerqXYlbB/9eaFxZR2NNCcWkRTj4z8BklQZFPfyxHImgpxUlvlBf2qQMQmkCoGhESZsMpw4
 z3RDTh/1QFXavPsFX4OuP3dtS+7m5UG2cN4hCEXyQu7lgpg9WktQPJyG5DircwcbGOogWDSV/nv
 +Y0QK7HDAoyzY6Hb67mFvfIfw37AwSv9HfkqIq6JIaRQ402qJr1n3QmhqmR4avsLysXNywNQ8D/
 5qA40cJoIICRCvigYIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfXycB0Sw+bExb6
 0ne3tLJmQb/lSVVLwUrad2LmTFT5VgMBKFqdo+PmSG1egPYTwI3F4HZF746Kt2DhQVSh6JZfDaY
 ZK2VLreS2EHif04Izk1z9qKqyI8CwPE=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1f1c03 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=j-Tuh90M1zDYSXcz0NgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: xUScJlXpXbXNQAl2HW3oNR_7CLiMB_6x
X-Proofpoint-GUID: xUScJlXpXbXNQAl2HW3oNR_7CLiMB_6x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130088

Hi James,

On 10/12/26 20:28, James Hilliard wrote:
> Ordinary TTY writes do not reserve a UART through physical transmitter
> completion. They cannot express a group of indivisible frames separated
> by wire-idle intervals.
> 
> Require a writable file for transmission. Copy and validate the bounded
> descriptor array and payload before taking the TTY writer lock so a
> user fault cannot hold off ordinary writers. Serialize the hardware
> operation with ordinary writes, termios changes and port removal.
> 
> Drain earlier output, reserve TX and let the driver release the line
> before the first guard. Reserve time using the driver's start reference:
> when the first byte cannot be timestamped, the minimum interval begins
> at transmitter-empty. Count a frame only after the transmitter is empty
> and the requested guard has elapsed. Defer priority characters until
> the message ends. If the hardware cannot reach a safe boundary, report
> I/O failure and retain TX ownership until shutdown rather than appending
> ordinary output to an incomplete frame.
> 
> Provide driver hooks to commit a complete frame and to bracket RS-485
> direction changes. Export the TTY write serialization helpers for
> modular serial core.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>   drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-

Too big to be reviewed (at least by a regular human).

Splitting suggestion (also helping bisectablity):

- export the tty writer lock helpers
- serial tX reservation (most important change)
- framed TX caps reported
- framed msg validation
- transmit framed msg
- RS-485 support for framed TX

>   drivers/tty/tty.h                |   3 -
>   drivers/tty/tty_io.c             |   8 +
>   include/linux/serial_core.h      |  68 +++++
>   include/linux/tty.h              |   3 +
>   5 files changed, 694 insertions(+), 17 deletions(-)

