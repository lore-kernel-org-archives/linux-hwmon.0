Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333439;
	b=zpf6WC3Aof+KpEvmIyFBZH9nw7e5u0DwrAibGDGsnJrhRPgg9HooY3TiVuxdWXxMJ/+m
	 JA5u46Nx8UQK5PTUXi30xWGJpYOitynoQ9iIRYixHJyZ0g7UpiNHMu7Ga9oUeDXZK+moD
	 fEFnP5l47bWGEm74LQe8+S3KsVgXochN4M/P1oKfNXxvEDUz9eLSytZi3hShfTyWOWsKB
	 UAO9qoH4RuVf5vQS+Rbn+SWOOnk3YpJwhJpiDsrxZPngOCgLQZscisF+IpWj0925RBIGL
	 sPebhPKIyjgSIeWeZf74cs1OzsDSzfF4+C2bVtnpfaefqH0T2ktHYir/K2nreSUxYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4qnCL27aHZnWiFe7QVynQKW4SJOeQfS2tgIa8vAbHf8=;
	b=J5+Di5ZgQw9haMOES8+2RKl3Y3O2qIQO1AvmeTF21ppEtNULaoI7JrL6P71fGaz8qyn+
	 picwPGKxPCSkQkjXnqWygUpFrhT4tyIwFIfxE9wxDVXiEZ789XqYcZ3HtrvmQLVy53+fx
	 8IjoFE0EWk/UMAd68aBghKiNSa1cttpTc6ojSUiiw0nkHKP6CfXvlvwVls+UGJKwcWLlE
	 yOtXpvtZ+XxjvtXjV2QPjh2Thg3UeB1F6gA5Wc7H77OCaL9wL+41ABptBllnD8H0t1eey
	 +n9N3R3FWLvvpOSj10QsW15/pVjbD4qy7qdjvwzuGcIGzUP7dlFG8FPkOcMaPMvqBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JDgl/Yn4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03970606A327
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 11:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDgl/Yn4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C5D41F01564;
	Tue, 15 Dec 2026 11:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333438;
	bh=4qnCL27aHZnWiFe7QVynQKW4SJOeQfS2tgIa8vAbHf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JDgl/Yn4GKZ0XYHFXcKXpO4QOPb3k7twvbso/atKJgib9KEYkxLMx87AGanNPqBtN
	 1rlxRBd47vul+vQJhK/5WMqdKkZW0pqsN2FygE7EvFroKhTOYjnv81HTu0+ZuYF3RC
	 bFeZiy1IQn1zsJoP746nKtaCRfPrYiumfLqYvS8vTOzjlnBwLjz/tw4ycsaOEZjU9b
	 nprZsZBFtXpwrtEUTm3WcCIxY/ON7uxNAhf80AoJ+ddyEvaAJakzaCJ0UZdTYwWe79
	 XsD6iJLapwv1dbG9K8oWlNMBBmRn+D4bmttDVAUCnIKu1XTn0OyHSUnV/INIMUpyAV
	 lA0qOdQVxkP8g==
Message-ID: <sashiko-outbox-270473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] HID: Make driver_data in hid_device_id a union
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:17:18 +0000

Sashiko has reviewed this 9-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797330265.gi=
t.u.kleine-koenig@baylibre.com
