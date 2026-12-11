Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013592;
	b=gJXbw2izQpZBo8VobXI5efFvCRhhgoMjl2vZSDfUPTj2buPs1DdfyrXgUnWhSzmgxi1N
	 hMy8ynylbrJynZVJzwcE0U37uQLqJ7dk1DcJHaxb2bqJMGSPp5IzGEiTXUv/hIknvTS1p
	 XxyLiXRcbMhDS3AaPdsPcf9piAFxiTx9EH9311Qq0ZZ66JUD+WkBXaE/uIAGVuZEjKnUK
	 xH3wu557z1OMPYMXtvz8/GwhL3o72ahY3/1IDJRA48hp/XzTX/O2f4/0ZettiWXkxeXjc
	 OxYo5xYQ8tc/R+mdCKDUC5EAkcd7ilC2woOVKFZ0w024teI9eZhTkTPKBxCtn2K4w8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UqeWzpJKKO5fyM4ZnN5+MyTcetlKq+Abe/iEZ1YDnYA=;
	b=W4VVmq8Rle7ChPiWdasfcQ/uCZ4C2PnC+x95jJOK0ctkg23acrzHEaBFtgTc4cOuWUY8
	 fcYp7+tVdlMu6Xyx8NtJ5SFjepvCsI1cwo9v5LU+/+O3PAbGw3nyexR7+sz8uBKDUZxgM
	 cBisSvGXz6F05/8g2X7GvqgtyjyihBidpLjqmI+rLtR5Rs4jl732gdXWdybdPhTftLE4f
	 2ljaW7T65IvIScA1YOud6KLClUs6pnQOmZ7vNPIFPuWExcjS16OuUxfT0pRKqnIXm3Sip
	 Uu+6WItaw21151JEaPtOL84YjbuklW8Y/YEqvQZZ//yWjF/wXomTBI1t98OUWqRZYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z972bWSr;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA64606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 18:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z972bWSr
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmJ1g0fXSz1XMYJh;
	Fri, 11 Dec 2026 18:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797013590; x=1799605591; bh=UqeWzpJKKO5fyM4ZnN5+MyTc
	etlKq+Abe/iEZ1YDnYA=; b=Z972bWSru6V0O8qNpO9VpCqIZ1yb/McG1crhsjM8
	RI/scA2lFXh+x8v2QU7x5K3GHkjKvwxrSmwNnDUJSydwRqAKr3FPwPZq9TZe8kAt
	d5jAR/5HxfeXXqhfzbaBij3YqOfx7EqFsdr+WXUMqztyfnHbgRZse1ssFsgZauCO
	ACQGIi66T7xd+MSljRM+plCTqTkXsC9R0k3UV+yijD69v0QxajfzHeAeLcAoU+h/
	nktpwTYv2xsAAUcZ0Ixc8eNqdEDuxL5RcyKkFNGCDuvgwJBfI7bIPFOx5DC7aA0r
	7KALqBP3ouohTg2vybSn8snttkIIrTsyF8DZ0RhtSJRfKQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ju7RqTCyK4qL; Fri, 11 Dec 2026 18:26:30 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmJ1f0kLNz1XM30r;
	Fri, 11 Dec 2026 18:26:30 +0000 (UTC)
Message-ID: <13cd26cc-bdc1-47cb-b448-37f715dc984f@acm.org>
Date: Fri, 11 Dec 2026 10:26:29 -0800
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
References: <20261211031744.1496331-1-bvanassche@acm.org>
 <sashiko-outbox-262482@kernel.org>
 <ef4eefea-727c-44fa-96e5-2f6c2fb5805a@roeck-us.net>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ef4eefea-727c-44fa-96e5-2f6c2fb5805a@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 7:37 PM, Guenter Roeck wrote:
> I could take care of the Change-Id issue, but author and Signed-off-by:
> must match. Please fix and resend.

Thanks Guenter for the quick follow-up. I will resend this patch and I
will make sure that v2 passes checkpatch.

Bart.
